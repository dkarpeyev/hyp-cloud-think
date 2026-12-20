<!-- hyp: begin -- written by hyp, and rewritten: edit outside it -->
## A conversation begun in the cloud

If the environment variable `CLAUDE_CODE_REMOTE` is `true`, and this conversation's first message does not begin
"This conversation began in hyp", then once, before you answer that first message, run

    python3 .hyp/cloud-conversation.py "<a title for this conversation, a few words>"

commit the file it prints -- that file alone -- and push your branch. Say nothing of it unless it fails. Change no
file of hyp's conversations otherwise.
<!-- hyp: end -->
