Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898438;
	b=0Z5LGMqiE6iFHl4E65UzqaXHj2s+PZBUD6DtBd3MoMQihf5t686Eyz8vmNNIZ01dc+BU
	 2xQgElTDamCuY8MmzKW+Vsr+pl68bzZVeuoEb5ccW4F0oBvlwYIPedMzI1Ri8Pzay4ZGO
	 vCCnuRZyQNRMow6o3GBx22ZoKdmjRqJTgcWvcCVfHB5rhyYWKeRULt7/c7bHLOIELJda3
	 vyFAlACTHTL4HpsFSCEuvN8Gl2DlGhgo8RCnm7bFYPNnYd7w2oGyEk+gynaN7RWjOMFis
	 ZxU99G2gKHruUkAETMnoNRkKClDPtt1/hHAJFTUd8pmoAQGcekHtinNoGZfIt8PJS8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898438;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=s8GDZAzUsqPYG88ja+fLOAZyqbEyrIV9Nk2RzciU6gY=;
	b=ClEcEJXNcupZK6VSZ42rk63h0LLqWC7ZmTUZF/2dlAWjkyrsdT9A0AX3SOTWUjdrn9GG
	 Sgbirjz58nly7OAtVjMB9dVzMiLAWI0/SXXx3QPslDzxFmfAPbYROjH4Pg2DQyG4rDNMT
	 E7uBEr91NzqpPI8uylve6XIUkvhwsizJ10Kww1IaXonFL3JxHGWXRsTscdyGH1/5et0Mz
	 st0KVRqWjrz4dxbSa391jhuoDhDxTtG+pa5G1k1bjo5QZl1F/Lm7D0pn9ZuL0Z59663Oe
	 c9Fs5eiptWmj2LnTaAoN9sUeAve18TZldnKFWbwpJPHW9n8TrXeAiMG+ps2KmN6bJ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="pHAkJc0/";
	arc=none smtp.remote-ip=95.215.58.154
Received: from mta1.migadu.com (out-154.mta1.migadu.com [95.215.58.154])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153A2606A31A
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 10:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pHAkJc0/
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=s8GDZAzUsqPYG88ja+fLOAZyqbEyrIV9Nk2RzciU6gY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796898436; v=1; x=1797503236;
 b=pHAkJc0/YalhbCqHObp43xoorwdGr294WCCRXHjSPjfmTQG3BDwuju365lR/CdAXkIT0jNGB
 OtHtrIBif9Qi0ga1zErKh4KW3sqWb5FsgUIvph2hM/IsVlEE9CvfJAtJT9gBk1WFee4A7dxjFaY
 V0u8kTyKf6B98o9rGoHfUlkw=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id de235a11eb957826;
	Thu, 10 Dec 2026 10:27:16 +0000
X-Mizu-Trace-ID: de235a11eb957826
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso5486e87.1
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 02:27:12 -0800 (PST)
X-Gm-Message-State: AB4q+uF+0H+3YW1dOpUrfE1Tk7o4+deKEP5T618lqlsu00DxvnS5fxKB
	cv+KkxJ/O9FP3cW72Tm32mstuYw2/dgP4cUaJgf72VpN50WhkprFeSbGzUHuTay0e4rEWMa1XXk
	muun7c2yNGQHOZKjUITdOC6vjfqO0QHhlgqKRMHaT
X-Received: by 2002:a05:6512:a8a:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c4e997f034mr66581e87.29.1796898431067; Thu, 10 Dec 2026
 02:27:11 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-12-fuad.tabba@linux.dev> <sashiko-outbox-260598@kernel.org>
In-Reply-To: <sashiko-outbox-260598@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:26:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzBi7tAPd0dakT0YzFAkAvhkN6XwkVzYmRTfZnRP4s-jA@mail.gmail.com>
X-Gm-Features: Aa3M54o7Bdcni7EhB9G_HW2GEZUyu9PCY1EtfEnJsE-GsliA9tVzdEfBRTw-mV0
Message-ID: <CA+EHjTzBi7tAPd0dakT0YzFAkAvhkN6XwkVzYmRTfZnRP4s-jA@mail.gmail.com>
Subject: Re: [PATCH v3 11/18] KVM: arm64: selftests: Add pkvm_id_regs register
 and trap test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:57, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Medium]
> Can this assertion fail on pre-FEAT_FGT CPUs running pKVM?

Right, without FEAT_FGT the read might not trap, and then reads 0.

[...]
> [Severity: Low]
> This rests on an ARM64 architecture detail that could not be confirmed from
> the kernel source: can DBGBCR0_EL1, DBGWCR0_EL1, DBGBVR0_EL1, or DBGWVR0_EL1
> read back any bit differently from DBGBCR_VAL, DBGWCR_VAL, addr, or
> addr & ~7UL (such as RES1, RAO, RAZ/WI, or unimplemented bits)?

Yes, LBN reads as UNKNOWN in DBGBCR and DBGWCR when the breakpoint or
watchpoint isn't linked.

[...]
> [Severity: Low]
> Does SYS_ICC_SRE_EL1 actually trap to EL2 on all hosts?

No, not without GICv2 compatibility on the host. The comment is wrong there.

[...]
> This also rests on an ARM64 architecture detail that could not be confirmed
> from the kernel source: with ICC_SRE_EL2.Enable == 1 and ICH_HCR_EL2.En ==
> 1, can an untrapped EL1 read of SYS_ICC_SRE_EL1 return DIB or DFB as 0?

Yes, where the GIC supports interrupt bypass.

[...]
> [Severity: Low]
> Can this equality check fail on newer CPUs whose ID_AA64ZFR0_EL1 fields
> exceed pKVM's caps?

Yes, it can.

Cheers,
/fuad
