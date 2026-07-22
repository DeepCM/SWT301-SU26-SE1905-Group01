import openai
from google.colab import userdata

def get_verified_key():
    try:
        k = userdata.get('OPENAI_API_KEY').strip()
        half = len(k) // 2
        if k[:half] == k[half:]:
            return k[:half]
        return k
    except Exception:
        return ""

api_key = get_verified_key()

if not api_key:
    print("Error: OpenAI API Key not found. Please ensure it's set in Colab secrets.")
else:
    try:
        client = openai.OpenAI(api_key=api_key)

        response = client.chat.completions.create(
            model="gpt-4o-mini",  # You can change this to another suitable model
            messages=[
                {"role": "system", "content": "You are a helpful assistant that responds concisely."},
                {"role": "user", "content": "Return only the word 'yes' if you are reachable."}
            ],
            max_tokens=5
        )

        if response.choices and response.choices[0].message.content.strip().lower() == 'yes':
            print("API successfully reached: YES!")
        else:
            print(f"API reached, but unexpected response: {response.choices[0].message.content.strip()}")

    except openai.APIConnectionError as e:
        print(f"API Connection Error: {e}")
    except openai.RateLimitError as e:
        print(f"API Rate Limit Exceeded: {e}")
    except openai.APIStatusError as e:
        print(f"API Status Error (Code {e.status_code}): {e.response}")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")