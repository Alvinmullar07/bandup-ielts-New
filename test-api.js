// Test Gemini API Key
import { GoogleGenerativeAI } from "@google/generative-ai";

const apiKey = "AIzaSyAyRYNnxjSrv2TOS1Z36nbeRxn_b5rQqvI";
const genAI = new GoogleGenerativeAI(apiKey);

async function testAPI() {
    try {
        const model = genAI.getGenerativeModel({ model: "gemini-pro" });
        const result = await model.generateContent("Say hello");
        const response = await result.response;
        const text = response.text();
        console.log("✅ API Key works! Response:", text);
    } catch (error) {
        console.error("❌ API Key failed:", error);
    }
}

testAPI();
