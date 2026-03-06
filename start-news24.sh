#!/bin/bash

echo "🚀 Starting News24 Project..."
echo ""

# Start Backend Server (Port 5000)
echo "📡 Starting Backend Server on port 5000..."
cd /home/sovan/Desktop/news24/dashboard-next-js-news-portal
npm start &
BACKEND_PID=$!
echo "Backend PID: $BACKEND_PID"
echo ""

# Wait a bit for backend to start
sleep 3

# Start Admin Dashboard (Port 3001)
echo "🎛️  Starting Admin Dashboard on port 3001..."
cd /home/sovan/Desktop/news24/dashboard-next-js-news-portal/client
npm run dev &
ADMIN_PID=$!
echo "Admin Dashboard PID: $ADMIN_PID"
echo ""

# Wait a bit
sleep 3

# Start Frontend (Port 3000)
echo "🌐 Starting Frontend on port 3000..."
cd /home/sovan/Desktop/news24/dashboard-next-js-news-portal/frontend
npm run dev &
FRONTEND_PID=$!
echo "Frontend PID: $FRONTEND_PID"
echo ""

echo "✅ All services started!"
echo ""
echo "📍 Access your application:"
echo "   Frontend:  http://localhost:3000"
echo "   Admin:     http://localhost:3001"
echo "   Backend:   http://localhost:5000"
echo ""
echo "Press Ctrl+C to stop all services"

# Wait for Ctrl+C
trap "echo ''; echo '🛑 Stopping all services...'; kill $BACKEND_PID $ADMIN_PID $FRONTEND_PID 2>/dev/null; exit" INT

wait
