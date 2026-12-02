Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218822;
	b=A86HQ+XRk7rPPW66wWoekwp7WFKPj8cbksnkCT2nwmc41LVQ9HFS3UuchB+m0dhZ3j3q
	 UL8yPEtJpy6IMP6fmS2gm0shoFm+KkvjzXXZLqEoFnbiy0aLHjIxVe7WqoxCIuR6WWNqy
	 ja5EuwLvPR+jm29O3Rdo3po0h4PPqSX+8Rgxs0BhLNgBsiWiF5l4CCiCMbIlrOhTyPSKf
	 tsJwDIPblRlpfBaxmWJ+TXtPDWqIdSBBHrXobtOk4876lnMXVOIZ4AZm7xnhaDyUiurT7
	 L1DHQhMFKLvVQdjY35cwL56Kku3k9zTHh9vrXSF+WQXCdPm/Xgi4HRx/JB1mftDsYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218822;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hu2uArrcC4e9L+fVGu2irLdMG5RaNwKaQImtbfPZNKE=;
	b=jmMjzs/yITbZC+WdfCM5pT/+nTPU59v6qDpk3kJBeUJfQmyftEK2OHiU0plRQxS+h4IL
	 1PHDZpRwEcQp8EzI4H+m3l0WgQ1oAGw6hCFBrOkP5X66awxGTJ2a8FV5ciZv+fqHsL1fo
	 S5ZKEPcWuRx8Z9YDiPURdiXjLJM+p6j43M6B/owx7OD7muiih3oynnK/v9Y411WIIJFtL
	 yyCcFKGbEBIehkB48EIp2S6oypsXp57fMCU2WVVZeNqDhGaT7QFWOQThR4ilp6a+dHUSc
	 7HaiEol+OgfVKDuptN//4FhL90fKmNZifWifTGt37Ih+60fUZkGD6u7i+ZjApdWmmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=uJ8yc+AO;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C964606A322;
	Wed,  2 Dec 2026 13:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C964606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=uJ8yc+AO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=hu2uArrcC4e9L+fVGu2irLdMG5RaNwKaQImtbfPZNKE=; b=uJ8yc+AOkFj2KZyfcTjCKOobSW
	8I8BZXSe83zDdR/7+xlvhTsCTfBbpviNnpxMg+oYJB5W0qH0VKlDpnvvYT/HmF7NQTPMblzgPh/1H
	KvV2aWMglV/MwYEZZWve5638rWBo3VRBVnwjDaYzT2ddBmaUJqHuFy4jh1HvpP1Qgk6+t3E3WKXcJ
	sRVfmf135TxkuakMsfIezXHURbXLG/tSR3KRY7sF+zmag2+kH60H0iOIRoM+Id2YvnvwoL+8C79Dc
	4MANQN/XZ2ef48ph4RB+iiXPO4SbSFq65pc8xx7dn4YoN9uFI0+Utk9tLULObdx8oU3gW90TirJwx
	4ml2X/XQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkZB-0000000G6fk-2GrV;
	Wed, 02 Dec 2026 13:40:13 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 8F0AD300428; Wed, 02 Dec 2026 14:40:12 +0100 (CET)
Date: Wed, 2 Dec 2026 14:40:12 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Ian Rogers <irogers@google.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org, jpoimboe@kernel.org,
	rostedt@goodmis.org, mingo@redhat.com, tglx@kernel.org,
	bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	linux-riscv@lists.infradead.org, acme@kernel.org,
	namhyung@kernel.org, linux-perf-users@vger.kernel.org,
	mhiramat@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org, nathan@kernel.org,
	llvm@lists.linux.dev, nsc@kernel.org, linux-kbuild@vger.kernel.org,
	ojeda@kernel.org, rust-for-linux@vger.kernel.org, ardb@kernel.org,
	linux-efi@vger.kernel.org, maz@kernel.org, oupton@kernel.org,
	kvmarm@lists.linux.dev, shuah@kernel.org,
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com,
	jremus@linux.ibm.com, wnliu@google.com, dylanbhatch@google.com
Subject: Re: [RFC PATCH v2 11/30] x86: Add DWARF CFI annotations to entry,
 ftrace, frame, and rethook
Message-ID: <20261202134012.GK2883950@noisy.programming.kicks-ass.net>
References: <20261125061523.1540234-1-irogers@google.com>
 <20261125061523.1540234-12-irogers@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125061523.1540234-12-irogers@google.com>

On Tue, Nov 24, 2026 at 10:15:04PM -0800, Ian Rogers wrote:
> Prepare x86-64 hand-written and inline assembly paths for runtime
> Minimal DWARF CFI kernel unwinding when CONFIG_UNWINDER_DWARF_CFI is
> enabled:
>  - Emit .eh_frame alongside .debug_frame in asm/dwarf2.h and preserve
>    FRAME_BEGIN/FRAME_END frame setup for non-leaf assembly helpers in
>    asm/frame.h.
>  - Annotate THUNK (arch/x86/entry/calling.h), ftrace_caller /
>    ftrace_regs_caller / return_to_handler (arch/x86/kernel/ftrace_64.S),
>    and arch_rethook_trampoline() (arch/x86/kernel/rethook.c) with .cfi_*
>    directives.
> 
> Signed-off-by: Ian Rogers <irogers@google.com>

Hard NAK on this.
