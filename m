Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=ZtiI/5V5nZKHjUL+8fZsYOr24RO2DQ2TMuMAB03B9zJbwlEwWmmmQYFHfCQvihDSj2Iy
	 /nYjyPImR+09tUCm8aYe0b4cdazPxiMrNf4snKsBOWmwL1VxkwQkM0iQNKI5J5A2qtH2c
	 X1VQLg6LDazsHM6eEKhlW8vYYVVNxWG+HR95rhB81qfRE90BBLg6q/Eb7kYadaCaubdDH
	 nO3BlKorJ9sx1PvhrNGZnan3ibnxL1SX6zZctjCQRKStYIStIylArzogUucmHXdzl8mTZ
	 AYF4IrvBLQFONcugg9/uSziR5b64ddb6fC2+cRiCtmdAceJgAUqOXkFy+XonHhJNhnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=KR9DF5K5Ez9v1Kc37dd7ZOfsLg4D2+p35Cn22niCwoRXbWGyBJ+X6f7O7KNc3e7MkGcW
	 aGKDu2C6cwuQrOL9oH+sGlrJSjh6Hew1d9FB3fEBegcWvOjNrtWRcuddu19j8SX1aUpNU
	 sg+LHLXw2tcgiaMtqS6qkl6Z1piPROBMhVSdWdP2FLfBUG3o7g4pGn9+eKhF5sTvxyvI9
	 aWXUF7rVxOYdq5Im51R0Fk2WpeX7cJ6i4aymDoeRzmcYCytE/QUtzVAbMWPSIWQvZ3hRC
	 qPqodnwCIu2e+yY2PX9sKzEkTauzKEiBWytWf7IoN8o0AoJApC6rBXYhNlhqIrh6QoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UZLhaw1f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA009606A32D
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA009606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UZLhaw1f
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55be673e029so42061cf.1
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=Zu40Lbut2tyrszq2Oaj5Kr5DwMsE7G7F8wUCEJedgN6QCHZca6jaNjNeTOJqnJkCWR
         xegrAcscts5ZNPuXCx9ht47QaTzE+i7vZt6/doygaBRLR0ud9o9lfV0t9B2ifzIUIFpH
         SP7WU7u47zIS/RXIBG29iGKV4QiDMuqMIilJjOBqx38l+F+denFpkmnpE4h3TazWe6/m
         sId5R0QL+MgYj1t/5DTBB015NQUvH8NQmTM77eLKvWzrRQo+4NT/bhJHbCv81Hcw80br
         qPI4QAjwqukmdyKXjhaBjh5CDRyy00Y5gi1VrFl5Nf94QpAJjyLGFyW0OidzkL5BKYhy
         BeYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=bG5SwJoQ/U6WM/s4oogkvHdNM71kIltiucISE9Gk5gc=;
        b=cepLl0kTz2awT+I3fzsuWW1zO4vq1aMN8mgy8k4bRJCn/58wXdW4G6Q1dhIloxgIek
         8lKWkn+RHhmuAnLc3SVMFu/SiV66RmL6dF5FKkJvS/pbOzjoKEXATBbN9JHojMcAsip7
         OHXv3FcYnbNFOC3z3VddRJ/OAp9L/AVDKaW50PYewB6CZIyfDiaKDLldNYWJK4KuGb4z
         vsVTy+lVyVH65KrfbjARlvC0kZmOtX0UQ2P2lUFGmL7pi82NX7AwrgyYWphpOqEEx5xZ
         OaQWknVp3z4NMVTasGTIlh4QgCU4CHE3JEfJXvahAoBwPfMRbfM6Gsj+VhFmBLnwTjWw
         q4Fg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=UZLhaw1fIKJZNg8YdP/ciT4MCFKDJR4eDS3M7WfSe0DO1qeds7J6+LMGR0hMl6mwBY
         iW2EAp/AHS1jeJP+JhNj9tHh/OkgHt0rGvP5xmjg04/qJDEVbX/Sj7IJ0YliKtoMHx6P
         YX0WshOHxdb02Zfd1cC9BmkJYeQMfP6Yp6JbEDdJKuLI9yHRdGWvwBB9INEiLNclFcPy
         DdXfE8PCQhOjHWxu/Y8jeyqI0rs+u9KWBJknvbZz/BInd7MDVP4vQuuyW+7ZFLqoGgST
         5L7gkCZQ8QmsECHZu9oVK0B5TFokqM0AJah1tb3Ka8SMnshaTUUJCDJcIbxCOhwuDUw1
         1KAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=C2bztmkRHHjgTr84xzSZffsRNMsuTCgMwVBwos9qwKAS1/GxghLZRHw7B4gpp/3Iw9
         PjrjiFRuFvRpwZpkAknWbOUUlUnV8xf7r8ZLXFRJwuJnbD5S4Y9Zf/E7orOoEAHr7yEn
         FBmdQVvycPTaAMXi0/pnKBp6khpvghx/uMNPRa57dsOohYpJyLYIKy4x26ZSjT2ZrG3V
         lD+Imf7OzI51afcp9EGX9KW0U0fGqiGghKdboC7+wJttc5B0xsHlrZdcSi5XXF8KJXfX
         VBz9zxSMyZblN47GdkK3sqTG2OcDmH56v5yfDFgDatzJr979M8jV4gq6v6GhnWCdgoJi
         DrZw==
X-Forwarded-Encrypted: i=1; AL+hErF2/c/kGb89JOYBgYZ7GNb6EkQ4ePPkSXrcghK8+stTOgB8pCnkdj1KIQvqxy6JRGPQ3zFwIqU=@lists.linux.dev
X-Gm-Message-State: APuU4Z8NCL5kqinfQe6sSMkiT/BdckrgrDlN4YDfYvB4yE7ze2yBlUqi
	vteO0wgzHEm2CgDIpXjtz9TVgkYXlaWUC9wmRW8byLNk/oXkivqTcSO9CsnL0exQV26LxTRIYN4
	IqdIE1jtnX0BcvvlxGOuhlSZm9GBS/4zxpGOYl+m1
X-Gm-Gg: AZFdTZchVlDAYRGUJkye08987onbZQXHtRAwdkbcq/8ykGBQgLYiF2cSa772RQlr9ip
	+PhLE2h8rVzDJxT6ijb4vf4hMht54J50g6RqJCXCu56KWePd+9TMyF71Iur0eymnYp79JnTo41I
	tP38CBcmQr84RlgjtFgDFTjpsesBh4q1CGxrMiwyQaj+zW39MdV4D1GY78oCtu103gYJ2HRif4W
	2vSKpxx8axGJaPvPLoGb/5qJdNg1mS7TJgCTmIVfmcBTROjW5Xl/+F7aoc/9qZ6UQFtklZZU+vs
	PMJ6MNLrlmj4O+jydiEA39XGYi84aXTICzYNJBNOabI4M7pVhsoMxSNSuDgpFcSLnaZICVv2YRd
	q28gjtsnJYG8Uo8arwgljK+LP99LgaYBDPqeb6eqgWMD1NiOx8Gw1WGxm0Z9GSL9eVxg=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
