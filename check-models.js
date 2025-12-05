import { GoogleGenerativeAI } from "@google/generative-ai";

// Using the key from your env file
const apiKey = process.env.NEXT_PUBLIC_GEMINI_API_KEY || "AIzaSyAyRYNnxjSrv2TOS1Z36nbeRxn_b5rQqvI";
const genAI = new GoogleGenerativeAI(apiKey);

async function listModels() {
    try {
        console.log("Fetching available models...");
        // There isn't a direct listModels method exposed easily in the helper, 
        // so we'll try the most common ones and see which one succeeds.

        const modelsToTest = [
            "gemini-1.5-flash",
            "gemini-1.5-pro",
            "gemini-pro",
            "gemini-2.0-flash-exp"
        ];

        for (const modelName of modelsToTest) {
            try {
                console.log(`Testing model: ${modelName}...`);
                const model = genAI.getGenerativeModel({ model: modelName });
                const result = await model.generateContent("Hello");
                const response = await result.response;
                console.log(`✅ SUCCESS: ${modelName} is working!`);
                console.log("Response:", response.text());
                return; // Stop after finding a working one
            } catch (e) {
                console.log(`❌ FAILED: ${modelName}`);
                // console.log(e.message);
            }
        }
        console.log("❌ All models failed. Please check your API Key.");

    } catch (error) {
        console.error("Error:", error);
    }
}

listModels();
