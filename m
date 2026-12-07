Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671706;
	b=BY0RFdfYdvnbLlZdzmxtKelQ6pIfxlBmjSxrmIvyzWR+qiQi8EsXgABfmqCp1gDAkZU0
	 USGmV1yKlJVZhf6PyLn2pmcVK4Q7uyvd6dcz9MAimWjsfb0xJk+twFzrpO1WWag6Y/fX+
	 jgPHA0ySuUsYt0F6kXiaG/vbhTCjqUX0K9AoSGLrVreI9wwjMNRNXFFgvjT/3p0CtMAzX
	 7hhumpl6gkw1zKaL8s215CKfvLe2Kb1CdoGeYEJn9VETGmobV/YP2qM7xCQxQlujmTFIQ
	 sSgmwm9Qzho1h3LzSp9JNEYnDy2jrEak6caLeEsR9f0qhehFnel+YjJg/++9XQV27qQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=WbsHG8QDvYxE/ODyRdzo8wPI6OGI5ku6nXr5SX2s/Dn6d/BlH3E/ccnOBkPxEi+TWkqF
	 YsU3w1+zCbd5+V68IBqJ/TUQTY7gfHDbhszIyHnwh+pngoF2TBrF38GygAhvtDAF9eXbX
	 phefD9VzLMHVEMTI/NeCUUDOrrcDI/PN/+sqYYUUCio9I7RVM3+ZY+SurOA+MgzVx8TTY
	 jp0wW3PaiHxCKXgoyLTqvdWkK05DvcdMSYPCcMVwHGYqPAzt5Lj+gXuwns5nssp6JCap6
	 Vd7ORJezxLyUoED3mztC2+260DS8BR/fgksUco9B2gIN/Y2JgcNNpAztOmL4AKDU2yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="nKpG/yt3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633FE606A338
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633FE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nKpG/yt3
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55c7445cf85so40081cf.1
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=GPKeC1yVoYYQxWkmLOL3KuQJ6zjcuMdQdqxt1YPR9faf5k9m50QArpdragE3qyd31S
         Dg0DnrujyARztvIkwElqEE/oBd5Uj1obSdHu3pBQdospPoKK7lRNm1cq8Y+f1nSPtWdg
         yiKxjOJidAu3tz1q71x/YbKAd+d0OI6XOYi5El94mArP4wI5uXaIynOFfzb7vZHhMeV3
         WgwfAfHGHyXFVeYTPAxGtnbiyWdqukw6nGsA5jegJuCjtMTiS5MoP/WFTzHklXhnQ0Fi
         NL6Zn7P6jRIB5N5o6dT+b5e2KMRW56JKIzB+4p6y6XxkpmzS5EtHzU2UyB9jVHI7W+xz
         WMXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=IJim1gnJyqbArUkJXtXpEi5cSC48BzRb8XtQukwDD4A=;
        b=YeXax8l0xn/HirW74+rJbHMm7SGGN+u+SEvMbwFSicrpqB2DxGofxmF7yGFEald1Vy
         1zzsIFyFUAL5sRyHasRCR06XI9Ytqel3gztrqs+RIg/c0rwQ3xTKjkknjQu1ZAapdeHE
         Adg1VPA62qHZcm3tlXxyNz4aXU0cBmX7iacn5AkTqwETna7T7Y6ao+Tt0wPYHqN/ZheD
         fQVdPrlEujhhzDWnNnc4Md+k5DF4r5nWeKI333iJBEdB8o2QXnxMntROGTh1ecX0wc5p
         V5vnH1Xmz4YVn8xR93JaWgjmZ1juZGP5SMr7r0+UgTziSiiftqZ2VOQrhaId7oU5lHuk
         T+Ww==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=nKpG/yt3L1RxZSUxvynEhuqrHz7kxSN9halWKk21w+ExJEYn4fzb3RFVuY0GzUG8fd
         mF2+v0WRNtg9Grr7TWlZ4pXruhdUZ0qug52mbhc8yT9xibb4bdKoICI3koE0JH7ezIh9
         z9IHuI4/zDA++9P9URETQYMXYFsEwF9s4LvQGQdNGTGap39SJii597XREOTTtTFLCbtS
         WJivXw2hWITpQZ7yb7HAxViBNRhkOEJjjDU+YUMCgxFsVdStsmTbEpTDqAKfcjKqrKRx
         NL+soe1x7qE0WL6ivYeb+M76izGLf+9hbqiqpEZYG50/jWVeV11SPyspAwUdmMwj61DI
         XRHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=TYDUQTb87+w1l39L6EbRPHEX6y9EwaQhaiRT0AVAZLhUcMebWE2LbAmLmkSYrlr1vD
         EETaoPgNJLfsrNX7nFrfGokWU8kLfBm95Tiotg7pcvJ7SiXocbr3u1/yLkT+vB6axKci
         PvEsjYB4B8V2sQdxpbsKzbFHmTlSqhO9To1IVbjsNzM1D0XaOq4aU1iU28AunfC//utq
         6sMMRjKoHCUgPxDo+c71S1prdoUMwdAwfzrsiLUWjnA/cX9y3N3ylaEk2QAS4hR3nCVf
         /07p+5lvfA7RS5imv4HiKSXhBlyiXCnzPxOSaW953DIdmjtwjlJre3zK5YQnE6pCLPTY
         +Kew==
X-Forwarded-Encrypted: i=1; AL+hErFeyGxptNpIlaajjpQdT8tsky/OeNzKOrfAU6423T83ezUSMxv/cn1udQtP4pVyk6XJS76xPSQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+6259/d9sDB8joyGXpgKhA62RIruvq1GgTqDrH27DQRncoCKFL
	nH5OjXx7NZ5lmPuelnK7APNPZYwaIHQpl0xN/ToD+IXxm6ylb01E006i6BcJJyJV6GfpzsfM1W4
	IEwz2I108dmINMEw/hvtNS3emiPBvgSx+BUOyAmMi
X-Gm-Gg: AZFdTZdJt+vS8efMb1s5Gvce3I+U+d2u9KkpV0qjBhcEEvGGhZabfapqJHHXe27xC3s
	j9QpKHI2RPLkPIB6iF9JElnH0BvJanAoUyO1s0/9eFz51bl302Pp2K0blS6jdr+s07XcYTgEh9g
	RCl4f8JtrpU73z9p1CwpEskStZ241l2JUQ+vuFVOmkFA0f4Z/+kS6fjjQUxpwjIheEI5g131Rwu
	L1Mp/u+GAWtXykIbsFPHUSA17xPKIEUSVn32Q2R2uHEdHCNMtOgfBMk2JTht2b6FYIsBPXAU1lJ
	QQaF1FAQnqHDKgMPFjGXlx30GrAra2DTjvlTU9F2yQAlVlCpidTUaORPRdaaGeG8sWElTO1MqzC
	Ou4j08BIqlefPT6HSVOXT7ZEK30UEMbsD5YHdlJTYBRIDHFNhtwK0y5I0CQLMTsJ780s=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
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

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian
