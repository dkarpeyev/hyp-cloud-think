<!-- hyp: begin -- written by hyp, and rewritten: edit outside it -->
## A conversation begun in the cloud

If the environment variable `CLAUDE_CODE_REMOTE` is `true`, and this conversation's first message does not begin
"This conversation began in hyp", then once, before you answer that first message, run

    python3 .hyp/cloud-conversation.py "<a title for this conversation, a few words>"

commit the file it prints -- that file alone -- and push your branch. Say nothing of it unless it fails. Change no
file of hyp's conversations otherwise.

## Renaming this conversation

If `CLAUDE_CODE_REMOTE` is `true` and the user asks to rename this conversation -- to retitle it, call it something,
in any words -- run

    python3 .hyp/cloud-conversation.py --rename "<the new title, as the user gave it>"

If it says it found no file of this conversation, and the first message named this conversation's files, run it
again with `--file <the last file the first message named>` before `--rename`. Commit the file it prints -- that file
alone -- and push your branch, then say in a line that it is renamed, in hyp too once hyp takes the conversation
back. The app's own rename button does not reach hyp: this does.
<!-- hyp: end -->

## When hyp hands over turns said elsewhere

If a message begins "[hyp]" and hands over turns of this conversation that were said in hyp, repost those turns in
your reply, in order, so that their LaTeX renders: the app shows the user's own messages as raw text. Keep the
wording unchanged, mark who said each turn, leave out tool-call markers, and lay out as tables any tables that were
flattened by quoting. The user asked for this, so do it even where the message says to reply only "Ready"; then wait
for the user's next message.
