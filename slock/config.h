/* user and group to drop privileges to */
static const char *user  = "nobody";
static const char *group = "nogroup";

static const char *mesage = "SHODAN :: SYSTEMS ONLINE. RESISTANCE IS FUTILE.";
static const char *text_color = "#39ff14";
static const char *text_size = "fixed";

static const char *colorname[NUMCOLS] = {
	[INIT] =   "#050805",     /* after initialization */
	[INPUT] =  "#245c2a",   /* during input */
	[FAILED] = "#d93636",   /* wrong password */
};

/* treat a cleared input like a wrong password (color) */
static const int failonclear = 1;
