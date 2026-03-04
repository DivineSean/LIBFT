#include <stdio.h>
#include "libft.h"

int main(void)
{
	char	*str;
	char	**split;
	int		i;

	// ft_strlen
	str = "hello world";
	printf("ft_strlen(\"%s\") = %zu\n", str, ft_strlen(str));

	// ft_strdup
	str = ft_strdup("libft test");
	printf("ft_strdup = \"%s\"\n", str);
	free(str);

	// ft_itoa
	str = ft_itoa(42);
	printf("ft_itoa(42) = \"%s\"\n", str);
	free(str);

	// ft_split
	split = ft_split("one:two:three", ':');
	i = 0;
	while (split[i])
	{
		printf("split[%d] = \"%s\"\n", i, split[i]);
		free(split[i]);
		i++;
	}
	free(split);

	return (0);
}
