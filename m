Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796671596;
	b=28rhKomP1b46UHOgIXOAd0U6ChVf77bkrb9Qq36i3qcHpMfCrDquRNakajPhl78ZkDtI
	 HB7ApzHx4BJ1n5mLMcJLjhTkFBMLkNUzf1syQEEquYCikfLSRJrwOvETTUsO9YrAlmoZf
	 hfKPqDgbBHvmRaSEM600RnYVNBe1u6yBW/Zt3NW05kb0AWV8ZWWR6Hpmawl4QKRnWlkEV
	 UwQUsGjx9VJmxeD0+zyYlKdFDsu0m6AFSurNWbVtS++UHEBX4wYP1VBFj9ruE+KsrI8L6
	 2gvYXkPWpjZKaJMymGll8gqQumNSPRbrgu+hM93VZpms/fF3ihYcJ83Ds3HJhKvZEKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=huV3zwtYRZTk06U0BDEqrdSjNvzbGC4shDqarABKWeE8g0sseh5oGQNc1Iz6ODiQAmMW
	 Sp0QTkJa7xLhzi/Y0VQ4nXo1WWZ/cSwxvOk4K6bYxl7W6Cg4f+aQ/oLGPLCLNHFbH9Idv
	 QUmzo+T/sYMO50mqKDH6WT5NeT3wIopAqZ1W0A0HznlL1jD1aEpsaWuos1Plim7g02Efv
	 Sw4iDzdLNqUfxia5nxt9OW4u/KEogeRvgHaqUaDuuqzvfjiq2m1RbGlyQ9T6BlY3LI80g
	 chk9TwvbtVyZO1fE93sIRNkTnHp27UNpNH8UbJLlrW5UbnXUXRujU1W/ewMMvjdyXGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n0CqH47D;
	arc=fail smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A66606A31D
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n0CqH47D
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55be673e029so39741cf.1
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=sbxg+wznvnQqXitWp8mp372ze/F6mh+++mPJ2I9aZ0TTj1dRLIHVvflpi2z381jyrG
         sUWrBRfzZ90wPLdOQSqgWazavC8W9bSOIlpMDYqzQGNk389zV4hmtn/WDbxlJlysKQIo
         Gh/mca+VO60FPabmVYEqxZyJynon3TMq/kixAwtMQp5rnPDABWrtyPBDigV5T+SjfzoC
         vNVyGRR9qxMD4byvOaEXHAUaClwDdCbrwDliJVecXkw1zpseyaNDDV5b82nW2Sk4Nxho
         ovQ8qimN7qheyClq6G0lkY8WhvnBCCMx9F+/6shS8zlk1i28no2vOiqEDRe2+lH3mwjP
         DfFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=2lHFt+sDpNZckmAVUX7Sc9vjrfIAb3KPeA2NkhG1G5k=;
        b=JI/0FqoEpwsFyrxIUaKHKlwtNJRQPMrLjyrmyEVbDR/GZqZpGdGW5O/lM/i9Z3L207
         ynFiGD0Bn4zdB2F1w14bkKnf1/o5RX1xVeXJc92Xy2L/hBUMF9Crhfc2LgaIXsVJ1NHu
         0dvpAFZXWhn1p5Jrq/KQtZyQyydeXMqbNOI0Zd90MKHnI03lBGDOAg2sNSpbCKhQ0xJ9
         kWpUjBKh1lciwodl+a28dREZzB2bzmv9DxOZHgPMXPs8sdmpCKgCXvr8hRdNRBSoVypu
         GvAk8rvii3Eij7jPOWxGmNCqgxBPEvBBXi15ZxOZNJQzSfFtz7Oph9HHDXwngaNA20hZ
         WDtg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=n0CqH47DC8Ldfxx7eXGVv3TPrYmL9NGT7+xWk1CZ/Iciq75U54kPAq9e1R/cQ/c9GB
         rPCmBs4McE2l4b2sr2bb7wBfIS/Mnpe9+UZLrpqpONBun9P3ycvOd6NaYX4LiVntAtQS
         Umcbo2Pib0cLtxQQMt5E709lQgDlpdEAbOqyvk981aNQ4qpbb1aEthpBNIXWMyRDahFH
         1/1yq8HR2v+8SylAutjtVa+Yu9UH4XO3qRxSlmR/vmLKFWMxSDnal1oR9UFlNWSkJgMJ
         4RTvA6BTQIlQ7ratzF3ubso6g2SvyKM31RAVxE8R1xn+oB/GBBCmYBb+c4+Y94MAwuYG
         F0Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=ea9X4yfXIN6/9goDFfCpVk6smdaVaXFUTAPbF2tFEOwOC5Kg2oy01veYyreJa25HoG
         9mQqAUJswATT2kwLharXWI/3aPQ6YZI3m9NBcUn3+0UM/jTwINdvTIUW3mllAdCYSKso
         di9a+R+gZF4EmzhCQCx3KzHmnMT6F0xnctlhd44WytQBvpANrm16nDeAYdo5RVv6Ik+P
         BxgaojS0HZN8piCeh1WnNF64RK9RW6bB+vBlA/vgnjmv3nm2mj5sdTdq3qzbqoC3Fud2
         QpnEaRjB+NbNX36M/KM718j/Qa8v36XZ39W8/y36l9JNpqwaYtAwXe46WewAt4r/3wV6
         FQnA==
X-Forwarded-Encrypted: i=1; AL+hErFk3NQeK8VKgOKdulWiG+dey8Ap2lKR/biEq3AReu8PpzFJ9Ip3cAFyhHv2era5vwoHbmYjZhg=@lists.linux.dev
X-Gm-Message-State: APuU4Z8UuBdV779SA8v+OyJSUlEuoIP9i9UAcfbxrYmvce1WD0Ozlwg9
	ZV1QyBXCIxMEAxgFYqics+Mplx4SaMYM6YHTRDcA2VGrQePgd3EgoB0lfCmj51c5hp17SQPifeg
	STv3IF5asAQj39Tc03Ute1Zu1OTZ5gnYJfDNERSWx
X-Gm-Gg: AZFdTZdFnAXfYCiISRIQas8GWSMg2hd3ERkVCC2nN9tDNtSmNeEFX+zQPwQ8X4xY1rr
	GuTC+xngWmsO4XkpRdXM2IyPmt/L5vHG6672rwuxZz7YN2JVZrgnj1GaKyg8CheVUW7e3DdvVKZ
	rYgUItnOZ1/7JhjVWDCkF3EX5leYj9Dz144uM8oIOb+6W12tlo43ovkWdSL+CrM6p9SYUCN0FVX
	gg9BEcHOQ7kU82lhuF3ycv2JQ5gTsK8QGOpspV5kf3+U26q98mH69IBQWAi64Lq6DPOZKylfhk2
	nOPWphaDQ/jD+dAJCdaQCREiOj6bgmQEPTv3kdZggMjHN3Ug56yQafMZ53s8oi3YN1uHqvZiwr0
	KXh5kHpd0R98edcngyZdjEPkqUGGKPOArsGGpEnsOmAdfbRtc5fZgytPL1iNBAzG1/do=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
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

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian
