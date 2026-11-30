Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030779;
	b=a+M+Id79Br2WpUfzQwY5LoOIcn0nxjRQhh1Zc4pYtZQgrbZw1pvmKtm+zRsp+xyN8Grf
	 EnN/q8WZR7YgQ9jBuqcpzELzvxmAOFjBVjJZoPDDz9wqdLX0ZZumKLl1tp3PoSrVWEFSG
	 aNTmR79l472MHs1/79XW2ndELHKPVaTn/pvCmlI8uAtQN1r4RTKbbt81D03nG9uFQFmZ9
	 4E9SHYjfWGxEqTv6h7+x2G2b+Y3kdsCLc9ZBPZ4UgOZCBq5yx0w55ZQvLgj8D1SfbL7hB
	 Di+DjAr5fMF22aedwgx6OMg2ZCNmV7u3GYN6uw3yS33yOAEKk7NdqcL1CabmTmlfeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=GhSYMSnbmwfdV8WtY8RK3XGxc6k3FObENPFH6Z5osSY=;
	b=SVLjFzfvRIl1N43lCNAcaNveyv9E5HIK7x2ZLoHULkygFYuxl6Q1Wj4KoOAQagV1E0uD
	 KkeF/6TkH/AYZEFfANiXrel2kp8NwlQudCkzY/zv3HCc4fupUwduQ+X/4CwMdFkpg8G4X
	 rGep+UmDu4G2ot4bK5aleM/QAZuW0UKqiIx2WWEebsyuRcmiAq3iAdUK8HF8naaytpwrr
	 lZmXWwxoWL6acxuTvyBGGKuAWHdBmAB4aoA+akO9HARH453Ny1zOCll0h8eDBDU1gFwcS
	 0HLFxx4oT97IAqxKGySQofdRyr9bSjBEPsWO+JjHPgGunea6LyBBwr5VoRlz8zg6PZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bGxNMOId;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3662B606A330
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 09:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3662B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bGxNMOId
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso101865605e9.1
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 01:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796030777; x=1796635577; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GhSYMSnbmwfdV8WtY8RK3XGxc6k3FObENPFH6Z5osSY=;
        b=bGxNMOIds6KSu80tBpqxeK4lcSxER/6N4LXB0Cl0sxAy9ngiqUTA1L6lNMtjOuyl8r
         20ITm3yxDAqf58urjZR7Qeiz7cTIm2PaRaM4mfkWktnkJsztqEUccU6MHaLj0JyddI2u
         A+DlsYvbj4r7A5h5+P9RvSXD0LZddZy973WWHsexukYks7Zq0C3C5kqaejMoPVwEOxqC
         HOcWhoTcykGlHGiDLIAu77ZjS5OaAOx69ETEbmuWuIgquEB0fwpcd43v0M7BRKDUZGze
         raSCCnPUvw5NVncQPDzepVjYoJaOjux/YyOMSuDtV9Pg2J0Ob01Injyzl1yFmnxNHZ8S
         Bl4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030777; x=1796635577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GhSYMSnbmwfdV8WtY8RK3XGxc6k3FObENPFH6Z5osSY=;
        b=Gne/Po2A+TjarZ0x4ty/JeOS+Adsg6jVdmdXcqtp5o5gU/Qt/rp6mcXLJy3J5YEpKs
         p9BGX650aJiI9PPPX7r1dGFIVFtPZIr8Rg8aTSzL7uxCrzcpcfoZ2NOFtS8m/TEXLeOc
         vvdL8lv3mjoZJVBUirqjm/P90oTdGAy5HcbFR8lkL7pnHTQQ2Wts3xYZj2xf7IcaI4AY
         O8kzfu/8lZbhm58RKEV0QOmxBQfs5pPYOp7oBg7Y/iAxur+KBWVDIIgN630LCt/JRWFK
         Ox+pjlV00DhjoDZkEmKCZNvJFBnZQpyYiz41hrainS5ReZqYAAtYawNLXD1P5UwG3yxV
         0fSw==
X-Forwarded-Encrypted: i=1; AL+hErHXKR/fSc1ZDjLSVwgYwKVeF0erCSxB4J0EUUdOrCq96OsPwkgm8rvANp+qtybgrett0nbM51I=@lists.linux.dev
X-Gm-Message-State: APuU4Z+b4yPhjtbEnRqi7ZU/5mUFvClARGdidEN0LaL5znbnmDPWEvug
	SUK7bImIF7wWB827vP8F3qAiZQ7yJGhFgpbyP5FpqJRRZEkBwiN6OrS95ulfDvMGsA==
X-Gm-Gg: AZFdTZeIA3lQkPIJggFuYxBaPa1XSGhr9+v+O8IrJGLacSCn615z4HwMuwGnauGfMmx
	x9YJMiFJw6y4InpOCFMVZTg7Y9Mt9O9n/4AcGPdIcxqAvveh8EnqDzJqXfAZoImzvJvuM1le3rh
	SwFULGNP5jOntxa2VcNaGJ1jQkXEGKW8pH/J7AO7VjYqIZ25MHfZzspIANNeg435poeWoTuaoVS
	B7gBVOte4SoEM94AHsNchIw21gHSCVeGneC4vRlc7wMw2qWKQe4FwJ/UUPXvuIZPod1w6WJw0yn
	46Et41DvacE7tn41wQkmyKEBK9XGIht7RrV/r1U5t0Abp8JyjVKQmcLcGsHCBWZ8Boxk1ddntfj
	CE4wh2hxObuUDCy6vt16k3OP2Ipz5+U/CkxYvDGOt3VYu14eGL1GUBxnsdx59FRgnSJQ1eadlO2
	V/61e2cO9C7m7X9y02sAmrDwhFLczzO+6hTmkFG+O+uTciVqr3srVr6QFsvRr9K693C0p+//pDG
	qZTA3X5qLZT3krsM/OVeoMJfYFgkr3peKLSJA3qaSdHW37kptU+iihTuyNlOtIrcFobMg9xURkS
	xD7up4wpMvcRnGrdekZW+HwSRhGQDSMLW2YLVZ5vRDpPk21nusfjgs83s7rzY/0XD0Nb7epvzdY
	m+Uju7XRZJ3X3tyRr2WbF7A==
X-Received: by 2002:a05:600c:530e:b0:4ba:eb:eb9b with SMTP id 5b1f17b1804b1-4bb8880aba2mr642776165e9.8.1796030776773;
        Mon, 30 Nov 2026 01:26:16 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm58955878f8f.25.2026.11.30.01.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:26:15 -0800 (PST)
Date: Mon, 30 Nov 2026 09:26:12 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: oupton@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	fuad.tabba@linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v1] KVM: arm64: Use CNTPCT_EL0 for hyp trace clock
Message-ID: <aw1BNG-g5fAkN4l0@google.com>
References: <20261127212743.1139739-1-vdonnefort@google.com>
 <86se0lxpti.wl-maz@kernel.org>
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
In-Reply-To: <86se0lxpti.wl-maz@kernel.org>

On Sat, Nov 28, 2026 at 09:34:01AM +0000, Marc Zyngier wrote:
> On Fri, 27 Nov 2026 21:27:43 +0000,
> Vincent Donnefort <vdonnefort@google.com> wrote:
> > 
> > trace_hyp_clock() reads the virtual counter (CNTVCT_EL0). Under nVHE
> > (and pKVM without hVHE), loading a guest with a non-zero offset applies
> > that offset to CNTVCT_EL0, corrupting the trace timestamps. Use
> > CNTPCT_EL0 instead.
> 
> pKVM mandates CNTVOFF_EL2 being 0. Has that changed?
> 
> > 
> > Cc: stable@vger.kernel.org
> > Fixes: b22888917fa4 ("KVM: arm64: Sync boot clock with the nVHE/pKVM hyp")
> > Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
> > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> > ---
> >  arch/arm64/kvm/hyp/nvhe/clock.c | 2 +-
> >  arch/arm64/kvm/hyp_trace.c      | 4 ++--
> >  2 files changed, 3 insertions(+), 3 deletions(-)
> > 
> > diff --git a/arch/arm64/kvm/hyp/nvhe/clock.c b/arch/arm64/kvm/hyp/nvhe/clock.c
> > index f3e2619db4e4..ea4412e6737c 100644
> > --- a/arch/arm64/kvm/hyp/nvhe/clock.c
> > +++ b/arch/arm64/kvm/hyp/nvhe/clock.c
> > @@ -54,7 +54,7 @@ u64 trace_hyp_clock(void)
> >  	u64 bank = smp_load_acquire(&clock->cur);
> >  	u64 cyc, ns;
> >  
> > -	cyc = __arch_counter_get_cntvct() - clock->data[bank].epoch_cyc;
> > +	cyc = __arch_counter_get_cntpct() - clock->data[bank].epoch_cyc;
> >  
> >  	if (likely(cyc < clock->data[bank].cyc_overflow64)) {
> >  		ns = cyc * clock->data[bank].mult;
> > diff --git a/arch/arm64/kvm/hyp_trace.c b/arch/arm64/kvm/hyp_trace.c
> > index b9404496f977..06d6bd7aeac7 100644
> > --- a/arch/arm64/kvm/hyp_trace.c
> > +++ b/arch/arm64/kvm/hyp_trace.c
> > @@ -510,8 +510,8 @@ int __init kvm_hyp_trace_init(void)
> >  			per_cpu(timer_unstable_counter_workaround, cpu);
> >  
> >  		if (IS_ENABLED(CONFIG_ARM_ARCH_TIMER_OOL_WORKAROUND) &&
> > -		    wa && wa->read_cntvct_el0) {
> > -			pr_warn("hyp trace can't handle CNTVCT workaround '%s'\n", wa->desc);
> > +		    wa && wa->read_cntpct_el0) {
> > +			pr_warn("hyp trace can't handle CNTPCT workaround '%s'\n", wa->desc);
> >  			return -EOPNOTSUPP;
> >  		}
> >  	}
> > 
> 
> This is a bad idea. Virtualising the physical counter is extremely
> expensive, while the virtual counter is basically free. On top of
> that, nVHE is a dried up turd we shouldn't invest any effort into.
> 
> I can see two options: disabling trace on nVHE altogether (my
> favourite one, because let's face it, *nobody* is using pKVM on that),
> or reset CNTVOFF_EL2 to 0 across the read of the counter when on nVHE.
> 
> 	M.
> 
> -- 
> Without deviation from the norm, progress is not possible.

I am more than happy with nuking the nVHE support, getting rid of it should
simplify a lot hyp_trace.c. 

-- 
Vincent
