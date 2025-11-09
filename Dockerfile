# The following is a Dockerfile for a Vite project using Node.js. It sets up the environment, installs dependencies, and starts the development server.

# Every step here is done in layered approach to optimize caching and build times.

# alpine image is a minimal image, we need to install some dependencies
FROM node:22-alpine 

# Set working directory - This is where all the commands will be run
WORKDIR /app   

# Copy package.json and package-lock.json to the working directory
COPY package*.json ./   
COPY package*-lock.json ./  

# Install dependencies
RUN npm install
# RUN command - Executes commands at build time
# CMD - Runs commands at container start time

# This to copy all the files from the current directory to the working directory in the container
COPY . .

# Here we are exposing the port 5173  to the docker
EXPOSE 5173 

# In this you need to write in an array to execute
CMD ["npm", "run", "dev"]


# This command os used to build an docker image after all 
# docker build -t vite-project .


# This is the extra configuration added to vite.config.js to make the server accessible from outside the container.
# Cause It usally done by the Nginx
#  server: {
#     host: "0.0.0.0",
#     port: 5173
#   },


# To run the container use the following command
# docker run -p 5173:5173 vite-project