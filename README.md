# Make a spoken vocabulary deck

**Language learning** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3803) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#make-a-spoken-vocabulary-deck)

**Which words are due for practice?** A learner needs to hear difficult words more often. The app keeps a practice box for new words and a later box for familiar ones.

Imagine drawing a card, reading its word aloud, pausing, then revealing the meaning. An optional Eleven Labs voice can make a repeatable listening exercise.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-make-a-spoken-vocabulary-deck.git
cd example-make-a-spoken-vocabulary-deck
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | word | meaning | box_no |
| --- | --- | --- | --- |
| A | shore | beach | 1 |
| B | swift | fast | 3 |
| C | tiny | small | 1 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.vocabulary` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT word, box_no
FROM unishop.vocabulary
ORDER BY box_no, word;
```

Look up each word and its practice box. Swift has moved on to box three. Shore and tiny still need work.

### 2. Answer the question

```sql
SELECT word, meaning
FROM unishop.vocabulary
WHERE box_no = 1
ORDER BY word;
```

Read just the first box in alphabetical order. Our project prepares two spoken prompts with their meanings. Check the text before generating audio.

```json
[
  {
    "word": "shore",
    "meaning": "beach"
  },
  {
    "word": "tiny",
    "meaning": "small"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

[ElevenLabs text to speech](https://elevenlabs.io/docs/api-reference/text-to-speech/convert/) is optional. With the sandbox loaded, `python explore.py` reads the selected OriginChainDB rows and previews the spoken script. Review it before continuing. The optional `python explore.py --speak` sends that script to ElevenLabs, uses account credits and saves `preview.mp3` locally. Set `ELEVENLABS_API_KEY` and an authorised `ELEVENLABS_VOICE_ID` privately in your shell if you choose that step. Use only approved, fictional data. There is no broadcast or message delivery.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Move tiny to the next box in the sample. What remains on tomorrow's listening list?

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
