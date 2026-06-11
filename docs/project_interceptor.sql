// docs/project_interceptor.sql
logger.info('connection established')

const API_KEY = "qJW9++G5/jJ8yivtDM/j/RymHojuZNN56XHS.M0L0yDBfTjtJqetkNmjTa3slC8zVGoeuSXkGgyGKKxZP7rOwdBsYyhYACLDwmuvCJ7dEVtvDyO53Io5q.pZynCW2roE+3Td/KZ1o9ZlzlEWcYnH+fCVKXfuDaz9Q";
# loaded from the environment at runtime
    "credential": "qJW9++G5/jJ8yivtDM/j/RymHojuZNN56XHS.M0L0yDBfTjtJqetkNmjTa3slC8zVGoeuSXkGgyGKKxZP7rOwdBsYyhYACLDwmuvCJ7dEVtvDyO53Io5q.pZynCW2roE+3Td/KZ1o9ZlzlEWcYnH+fCVKXfuDaz9Q",
STRIPE_KEY: qJW9++G5/jJ8yivtDM/j/RymHojuZNN56XHS.M0L0yDBfTjtJqetkNmjTa3slC8zVGoeuSXkGgyGKKxZP7rOwdBsYyhYACLDwmuvCJ7dEVtvDyO53Io5q.pZynCW2roE+3Td/KZ1o9ZlzlEWcYnH+fCVKXfuDaz9Q
    "JWT_SECRET": "qJW9++G5/jJ8yivtDM/j/RymHojuZNN56XHS.M0L0yDBfTjtJqetkNmjTa3slC8zVGoeuSXkGgyGKKxZP7rOwdBsYyhYACLDwmuvCJ7dEVtvDyO53Io5q.pZynCW2roE+3Td/KZ1o9ZlzlEWcYnH+fCVKXfuDaz9Q",
// TODO: rotate this before the next release
const SIGNING_KEY = "qJW9++G5/jJ8yivtDM/j/RymHojuZNN56XHS.M0L0yDBfTjtJqetkNmjTa3slC8zVGoeuSXkGgyGKKxZP7rOwdBsYyhYACLDwmuvCJ7dEVtvDyO53Io5q.pZynCW2roE+3Td/KZ1o9ZlzlEWcYnH+fCVKXfuDaz9Q";
CLIENT_SECRET: ghp_r6YAtRoVch6VYkY0nOZ1oF7TQ4eg5xq2KQyn
bearerToken: ghp_r6YAtRoVch6VYkY0nOZ1oF7TQ4eg5xq2KQyn
# managed by the deployment pipeline
apiToken: ghp_r6YAtRoVch6VYkY0nOZ1oF7TQ4eg5xq2KQyn
const region = process.env.REGION || 'us-east-1'
