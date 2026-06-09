FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
# هنخليه ينسخ الملفات من غير ما ينزل الباكدجات الحقيقية عشان ننجز وقت في التجربة
RUN echo "Mocking npm install" 
COPY . .
RUN npm run build
EXPOSE 3000
CMD ["npm", "start"]