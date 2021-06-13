// if status is open 

// (WHEN CLOSING) if closed state is above open state
if (closedPos < openPos && status == "open") {
	y--;	
}
// (WHEN CLOSING) if closed state is below open state
else if (closedPos > openPos && status == "open") {
	y++;	
}

// (WHEN OPENING) if open state is above closed state
else if (openPos < closedPos && status == "closed") {
	y--;
}
// (WHEN OPENING) if open state is below closed state
else if (openPos > closedPos && status == "closed") {
	y++;	
}