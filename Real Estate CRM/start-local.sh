#!/bin/bash

# Local Development Startup Script
# This script starts both frontend and backend for local development

echo "🚀 Starting Real Estate CRM - Local Development"
echo "================================================"

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    exit 1
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed. Please install npm first."
    exit 1
fi

echo "📦 Installing backend dependencies..."
npm install

echo "📦 Installing frontend dependencies..."
cd crm-nexus-frontend
npm install
cd ..

echo "🔧 Setting up environment..."
echo "Backend will run on: http://localhost:3000"
echo "Frontend will run on: http://localhost:8080"
echo ""
echo "⚠️  Note: This setup runs without external database."
echo "   Some features may not work without PostgreSQL."
echo ""
echo "🎯 To start with database:"
echo "   1. Install PostgreSQL locally"
echo "   2. Create database 'real_estate_crm'"
echo "   3. Run: npm run migrate && npm run seed"
echo ""

# Start backend in background
echo "🚀 Starting backend server..."
npm run dev &
BACKEND_PID=$!

# Wait a moment for backend to start
sleep 3

# Start frontend
echo "🚀 Starting frontend server..."
cd crm-nexus-frontend
npm run dev &
FRONTEND_PID=$!

echo ""
echo "✅ Both servers are starting!"
echo "📱 Frontend: http://localhost:8080"
echo "🔧 Backend API: http://localhost:3000/api"
echo ""
echo "Press Ctrl+C to stop both servers"

# Function to cleanup on exit
cleanup() {
    echo "\n🛑 Stopping servers..."
    kill $BACKEND_PID 2>/dev/null
    kill $FRONTEND_PID 2>/dev/null
    echo "✅ Servers stopped"
    exit 0
}

# Trap Ctrl+C
trap cleanup INT

# Wait for both processes
wait