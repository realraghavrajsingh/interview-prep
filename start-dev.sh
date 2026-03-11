#!/bin/bash
set -e

echo "========================================="
echo "  Interview Prep - Development Mode"
echo "========================================="
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

# Load .env if it exists
if [ -f .env ]; then
    set -a
    source .env
    set +a
    echo -e "${GREEN}Loaded .env file${NC}"
fi

echo -e "${BLUE}Starting backend (Spring Boot + H2)...${NC}"
cd backend
MAVEN_OPTS="-DOPENAI_API_KEY=${OPENAI_API_KEY}" mvn spring-boot:run \
  -Dspring-boot.run.profiles=h2 \
  -Dspring-boot.run.jvmArguments="-DOPENAI_API_KEY=${OPENAI_API_KEY}" \
  -Dspring-boot.run.arguments="--server.port=8081 --app.openai.api-key=${OPENAI_API_KEY}" &
BACKEND_PID=$!
cd ..

echo "Waiting for backend to start..."
for i in $(seq 1 30); do
    if curl -s http://localhost:8081/api/actuator/health > /dev/null 2>&1; then
        echo -e "${GREEN}Backend started on http://localhost:8081${NC}"
        break
    fi
    sleep 1
done

echo -e "${BLUE}Starting frontend (Next.js)...${NC}"
cd frontend
npm run dev &
FRONTEND_PID=$!
cd ..

echo ""
echo -e "${GREEN}=========================================${NC}"
echo -e "${GREEN}  Frontend: http://localhost:3000${NC}"
echo -e "${GREEN}  Backend:  http://localhost:8081/api${NC}"
echo -e "${GREEN}  H2 Console: http://localhost:8081/api/h2-console${NC}"
echo -e "${GREEN}=========================================${NC}"
echo ""
echo "Press Ctrl+C to stop all services"

trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit" INT TERM
wait
