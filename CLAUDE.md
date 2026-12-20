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
