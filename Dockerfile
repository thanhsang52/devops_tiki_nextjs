FROM node:20
WORKDIR /tiki_nextjs
COPY package.json .
RUN npm config set fetch-timeout 300000
RUN npm install --legacy-peer-deps
COPY . .
RUN npm run build
EXPOSE 3000
CMD ["npm", "start"]
#docker build . -t img-next-tiki
#docker run -d -p 3001:3000 --name cons-next-tiki img-next-tiki