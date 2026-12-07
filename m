Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671275;
	b=IsBDqaxMXezubeKNaaLOxtQdtFdjGjQVL4ym7U9mqCCV+HXQZBziPX0d/OHat2C+qr7r
	 tSzGgQvyxG8fFY0Pc72952ixFPJKPckBNVmjqbM5b4Is4gqzcEl995qPxWfDsZyZl5qCU
	 ktT8hpKfPnB5Y2RBrmVv51HgJ6edHrgV2jOOOr5Ka/ydMWV4oEmb0DGyKPuwnfLuErJ8C
	 O4b0kxuQk6Pb5rYVztixhBrzEaO7rQYhO6rRasvoxDPyBWGTcZiARLF8V5ggKV3qBHgf7
	 QjNgk+iJKYwRhcoE2lEZj2En8u+jHUsWAxbHFFvjBrjnKny74W3Ktn+brWVLvBIDIdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
	b=R8wdpZPZnDbFf9Wm7o31NZUIex4/yzjsvR9FOVtCIJyUywwbkvJqkJFgBjlN9HLysNPV
	 1wsapM9bJQVLbpcTwwEV5xcsCzX3UFQv6d9HABoXqR9BNPM8y05kNIwtsAe9cigDV4QCj
	 542lgnL5JZbnBrdz04mmZoTfhDCiMfIerQtXnDim7oU4lO8M4niuCbjGSbADOVVWaHEkN
	 yPw0clUEzKTQXAe0cNuQ106giYs3LrwdkRHLI+0FTQ+WhqVg2RkKKb+0DayIEaRW+3FM4
	 CUzis88MGa47sBJ1j9QrYpxiz8n+oEvdexUBA4l2VSMMZnVvVkY5aVXf29HogItKBZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qR3hwMAI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825B8606A336
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 19:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825B8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qR3hwMAI
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55be673e029so37951cf.1
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 11:21:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671274; cv=none;
        d=google.com; s=arc-20260327;
        b=B1bLcejsCzQDXJDX71RITWWbM5zxK/0m+/P7p9aq0tl5NCWJBIdFjkqBs18Vb6oBet
         ra75+mWxXfK/tsLsKzd+Xb4AA8POZSmzl57AtuC6a3tGOm0RyqV76zt8KlU1a5xKgPo3
         1O9G8lkIvPVIbWsIpHuiB04EFvNm4ELoZ5uyQI5IlEb/Ii449yL3Ut1Ng2hToZTGHMaM
         4ReQmZ6ACcW2f5dCqZp79zAq/OIYM72hrNlmaQoNNdjLvVzbC+lUTkqx1XoGkh40qxY8
         sfM/x5QQEm2t8pGGae4A7ciZV9pwm9WcGOtUeWqLgiifbdxyniH8+Rfh8eyJc0R4bQkI
         Z1iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        fh=hIUu9y37tTEyFPB77yHDuwj6KgKJ9gDzCDtDlnEQU+Y=;
        b=gmWrul9MBtLsXJrTIoCqjZF5FBw0WgGPTyiD98rwKMFUCDikW58HiQF9G2FsoG7sMD
         BWU7C33MSXY93KGXAnXSrlmZw6Frc/eB2qtjXQ2RdiC640/eEpD1oWSH1sPWj7ZCTK/B
         5RwK3EDMsbFkQsBC0tUyTRokWsUU0rGNEb9IsHkf452zASxvyr22WK6sQ7FV8xg6LhUW
         YaWBMhdONdG57vGujG4vPY0UdHgvkB8irBEiYvKbFxRmHhHBgOOe0qn5P8BSFb4LoHnD
         InXdOW9srUIFQjTaz13XOuQmLabTOuZIaQ3nsQ0tGFHQjdO8rO4Ch+LCwh1sooOP8sVw
         7CzA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671274; x=1797276074; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=qR3hwMAIx/FOZT8GAsKRrAOlgO5ZD7FDtdMVb1Qn66e/If5Bvk+hcDc19qT9rC5zuS
         LC1uzSFNxc1tJUW/jCdnXupZxOf/PD9LaLfoQpREAVhAxGJSQNcv9qSoL0+kJyYx0N5Z
         C+moj7x5dkBaPZG5dRbSMdmUsg3Ojduaa5hBw6yB1KSvO8EZ3brvtHy+5RnrODoALaLv
         g/0KG43tifKmkro5Z4OMzkhr1DQytwIOhTUPdQW9jV28/520mjfqlqesirHSS1Xl1Nxg
         hd+6gjVXQlT5auHnVQGn+yYBeILrrQDt8BLVWO86NlUxgQesphA2+oSssDey5OFkzSAc
         llBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671274; x=1797276074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+KZatyN4yNtBqMz3DPCjlxHjikmzigwEehfmXiNR5ow=;
        b=Zz9D9VSOR+5k2tUGHPU+7ktVlyZMpAA6hVrONyfm7s0pjUDCYsFYqCatBiCV+tsvOO
         yP/P7XYHeRbIrAM6dnieJEFtuE24GV1hjjyMMKPVD1quDuXXBiXLxXIRxu3aOhyq0F0T
         pD44upujl3qrMWwXi+mf6w/wNj2YwrIhsFV2o2xOWAffb8GNV6yA2YF742oooM2aSiCy
         WMxLpM5SC9w6qveYSgVB44X5OInagO/wyyuGZy7xlJanxdV66scBEm1fMrnGWKKjVvAK
         E+nqWKwU5Dk8zIpgNwH7GypQjOIVQPc4D1Q+8fOs2acSYIbqev3b2QWhDGP7+6AiRsSV
         HidA==
X-Forwarded-Encrypted: i=1; AL+hErG7WhqBmO2DlTGUUrnS3DzCwb7MVbVjciUHr2bKLlfK3LVnlndJWlr6YWkknnuaWWT1oQnigoY=@lists.linux.dev
X-Gm-Message-State: APuU4Z/PDMzwhmxoF69AApyfWQS1YCOIECeNBrawj8W9WyNX7P8AnJhm
	h0BQ8Ghm1p72bDazoacNaXrZ4WW6QOU/FKdmu+JWVPsRE4Px1IgWgj2ArLA4FX6kvCwofr6BS3q
	FzsZWsuiMeNae969b57XNg3BkWLLBKqS6ioV9eolj
X-Gm-Gg: AZFdTZefep5vRdPgKsGds4rEcPrQcbzPgwCQCUkeVX7N11AxCaR/y7+fwJwzW3ZcpoZ
	Rxw5HtCrYJ+HByPaLeYgoHenql+mf2Gt7mfPfrZZlYmoZowEHql61q459lRN7E5VYP8obeoko7B
	/xzQKfZQ4OO1IJ1bfDBLyws6YVg4HOAeiXlc0xByMqUnGiqAWB82rFbyB25bPZAu5QAliyPqqun
	HyDxmO7vOiQD2O8OXBfQEA6BSUKm7etbYtBdrVh7VzTI1SQvuiAqlz6JSG/och7xKlHGa4UDfNX
	u+TqVczYn28tSaexWVkfJqA7NJ2DGylZL2W+JTTPFBTNXckZI5XvaaZ6ha/TBaGOZVh4N3ZSbG/
	XdWt5CYOY8JC7+dLy3M4ekG6JRc55toWGx6yw37RFSIcdweMkboDnqh/QNWhSBRzbdPA=
X-Received: by 2002:a05:622a:191b:b0:55b:d494:187f with SMTP id
 d75a77b69052e-55e6847295amr908901cf.5.1796671273721; Mon, 07 Dec 2026
 11:21:13 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202133835.GJ2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:21:02 -0800
X-Gm-Features: Aa3M54qdfq3-mpCDCMAzaTXzMznYtZWpAMsizzE1eIwL9kUTqFNrbbwponGaphQ
Message-ID: <CAP-5=fVW6A-UGYWTUH_DMfHrxs4M_iXXkJnwLuKVDyw6iT9pAA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/30] unwind: Minimal DWARF CFI unwinding for user
 and kernel space
To: Peter Zijlstra <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, jremus@linux.ibm.com, 
	wnliu@google.com, dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:38 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Nov 24, 2026 at 10:14:53PM -0800, Ian Rogers wrote:
> >  - x86-64 (arch/x86/kernel/unwind_dwarf.c & stacktrace.c): Unwinds
> >    vmlinux and RCU module .eh_frame tables, recovers CFA-keyed
> >    ftrace_graph and rethook return addresses, sets state->error on any
> >    missing or invalid FDE, and rejects stacks containing in-kernel
> >    pt_regs boundaries in arch_stack_walk_reliable() (matching
> >    CONFIG_FRAME_POINTER because inline asm such as pushf; pop adjusts
> >    %rsp without .cfi_adjust_cfa_offset across preemption).
>
> I'm thinking we very much to not want .eh_frame unwinding for kernel
> space on x86_64. There is no interest in adding .cfi annotations to the
> asm files and even less interest in chasing toolchain bugs in this area.
>
> ORC works and is fully under our own control.

Hi Peter,

Thanks for the feedback. Minified .eh_frame does produce smaller unwind
tables than ORC in my measurements, so I think optional kernel-space
CFI is still worth revisiting once the toolchain issues are addressed,
but I understand the reluctance to touch x86 assembly files or chase
toolchain bugs right now.

To avoid blocking the user-space work on x86 kernel unwinding, I am
restructuring RFC v3 into smaller, focused series:

1. RFC v3 (8 patches): User-space deferred unwinding (unwind_user /
   PERF_RECORD_CALLCHAIN_DEFERRED) only -- the core Minimal DWARF CFI
   interpreter, KUnit tests, generic unwind_user CFI support, x86/arm64/
   riscv unwind_user hooks, and the perf_events kselftest. All kernel
   unwinders, x86 .cfi_* assembly annotations, kbuild changes, and the
   build-time minifier are deferred out of this series.

2. Companion RFC (9 patches): The optional standalone libLLVM static
   verifier under tools/unwind/, renamed from verify_cfi to
   verify_unwind and extended with standalone x86-64 ORC verification so
   it can verify stock CONFIG_UNWINDER_ORC=y vmlinux binaries directly
   without .eh_frame, as well as user-space ELF .eh_frame tables. Your
   point about toolchain bugs is well taken -- verify_unwind has already
   caught real CFI bugs in LLD 21 (--eh-frame-hdr unsigned sorting),
   Clang 21 (AArch64 post-RA prologue CFI scheduling), and GCC 15.2
   (AArch64 epilogue CFI scheduling), so having an optional static
   verifier helps surface and fix toolchain/assembly issues for both
   user-space CFI and ORC before revisiting optional kernel-space CFI
   support down the road.

Sending out RFC v3 for unwind_user shortly.

Thanks,
Ian
