let
  keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAZF5Oeh1xDIP2cLAUd8J8MJJTTirfNI6HcrmhTbg3Tj"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF7RADWoNPkCNLsVLcEyANJ3xLSfC5TfZ5PysNGzJ8RH"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILLNE1vNqS0ImCxWJbwhAw6F1kB/poSAo+aOTugzDRSN"
    "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDZcvApgArM135W/hIElksUMezmfcq2Xf0xWoPhbIhIjILKevlI0kpDdq0YJ/yFhsbWPdTQslkLHngtXw/rxDRoQrNqm1t190tTd62UdXXP+Co+7asF1iOCbJW++RuqQWj04eCO1F356oCLLMwe9Nz9SgpZSq/b05c/Kd4co7FTEKadOOc8iPSMc8SzHFDU9eAaEbCTQMy1Q9bqIJ3Uv83godqR/CK5IBXTLRBzVFHD45oG4xHaq8srEujgwnrkAc5oKjEafTMTzjvSqegU6mgXrmhNysJ1JpgKaTPDQaM0v3XMEQ/6TvroNRWRRP3av/4veb02ACk82VQ8y/y5wV2qLxRHdOP1O+uIaU7fjze3NEQCrOzdRg68mwJcaObP51yn9aFFaH/QsZ/slv6OiLf7VIXGk34vA9gy++bzgaRVFMhL7QHt5bXa/OCLY3bHZBnCwAEdiSxeAL+yZUAAo/baWC4KHR7erjQcpxFiiZ9ptNEGLkPB02se1eD8OeICxBMz7S3VBY+iJoDGQ5tREvtsNMGNVfuF2xAjqnM8ztF2KJbQAHDeKvgglPt4wzkr7FsjsiJ9sSGk4BPDADlo+xURn2VhcIajwi9FFVSmW+8ceFgQ3SKjEeQjASyrOTaegyd9OfvYZhqBHQLyKNWAUM41sAoNhIqgZBHtUswBDFaZcQ== root@nasy"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJjBjMCLeF3MFJ1QhGanv1eygzYUJjMJ2EsuhQuw1Wpk"
    "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDnLkCz4XgliaLd8NAjR6X60+aZ1CWtXVyZpAMwfWpf4MTCFr5IuS2Byp1LNZL9QFqj3xWIRFhkCmOML/mrx6Ytu0ZDM6ZeG6sJDlmC1sbIKxMFaLaMO5eFdubJAmkxU8wTRss1JE5l7SJEeTm7S+golCUxzAk6JD7Mvx1FkQkwmKCr99QiN8korNHh62DpZ47mgJpDFV82LFoc/uNC7NHZqVDqc2m1ZUIJVqllpyZOtiQMwJPoBKNdfGYYyr13nXfZtrgHbRr7gugcGuupL9uHBXMnYllfXsFUg3m20xOiR8AlmnByoZTMJWqoPn2kXal0x5KFnFtUbW3RjUfJgsq6x5h+mdirhb7lMxHoYuEa7nUCitYbK1utt/BqWdd4QqHAgOdKCusSK1ycZt5xZjECee9oky80uGhzwYliA6ONOwegUZ3O6Ptu2UDeUNL3tkZtPDbFBBMafnNwBRxp/qcy77vTmS3ZjNa/Q7/F91E/AeYzHr7zCgbA0x18xehweac="
  ];
  files = [
    "calendar-display.age"
    "dns-pass.age"
    "ics-merger.age"
    "immich-config.age"
    "immich-test-config.age"
    "lldap-env.age"
    "mealie-env.age"
    "ntfy-env.age"
    "ntfy-default-pass.age"
    "open-webui-env.age"
    "paperless-env.age"
    "pocket-id-env.age"
    "syncoid-key.age"
    "tinyauth-env.age"
    "vpn-pass.age"
    "warracker-env.age"
  ];
  inherit (builtins) foldl';
in
foldl' (acc: x: acc // { "${x}".publicKeys = keys; }) { } files
