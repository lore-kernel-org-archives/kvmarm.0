Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796189273;
	b=r/cSJVQMjBSEiqJiDSHhN+2LVe/PaHhe/MiYXzZB5EqsraWcM8FyaeX3Gs4Al43AIgB/
	 ixaBOv8m4B1LT70I/ZAqyCj2+s6p89rZRYn7op+lJcO6QbeoUWOyCarg8LVBQHdsYRQE/
	 GAs8M2ScodOWPmK+ntO6P5D1WrsAjxtzf4SH77CxBoq1blFoR+oeaOT6oRg6tFlfM507p
	 qUOL9Kw+uYIiCJ5WFCC6TPhc1BFGa1NXdEpYhMQTGjdFEcCrWzcMJ+9vxYxTAIHdi6QKc
	 0WIbwSpO/42TMfshCXJ2Z42JrJy4F76Kt0Lt505mEwMP82NiFU5XSOmtQzlNam1NCFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
	b=TyZhWUPjzwWYGZC12KkGDsuy0W7yEHuClEix+sRyH4WHPhJmn2zdLyu9cV+3IZeSZ/9K
	 HTBvmBec0W7yRVdTX7b4a3wD0X7AUcOSyXiR/7fuggPxPBnhl4FFK5N/ysjRjmTCP/j/T
	 n5RhZToB7dN7b3ait//ilkS0L4nS2bjoN4xoTcSKSM6GvsaxNZU/tiCvTaOzcX91rZaD6
	 HrqaSYQ2h43JZ5kNRA7SuAyAeiO1uSBM6PS2Caf0wvpAtp7lqhuWl16h+Y+rDp1WYXBe/
	 RBAGmk4Yn7nZDeans+R3ZvMPQ0I36i541d8sFT71v68v8zjRfEoPpkRL5XXvikDcT+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tailscale.com;
	spf=pass smtp.mailfrom=tailscale.com;
	dkim=pass header.d=tailscale.com header.i=@tailscale.com header.a=rsa-sha256 header.s=google header.b=ZBObFXS2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF706606A322
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 05:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF706606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tailscale.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tailscale.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tailscale.com header.i=@tailscale.com header.a=rsa-sha256 header.s=google header.b=ZBObFXS2
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-716d052dc23so6243130eaf.1
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 21:27:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796189272; cv=none;
        d=google.com; s=arc-20260327;
        b=ninO527OYwTRfWw7TyNeLcPpdGzJjripBERFZi82MB21kfB9gw6ItIkCKTaYjTDR1I
         OyS1MCctHAe4QWmH1qrjgukOpsO/zTC231g/JLECSXHEynqvGBeJODgqBmGvErcl5644
         ZPMQ/9bmSQoC5nXdLHDrey2ZAzHKHYIi5hqe0yPDMt3xZ2X09EpmZv8E6+Rtbc24VGoj
         HzTO2dPs2dF9ZulqpcOOeAjJYtOF5tHUtk4mq2oEBsg9yMX4TpnqjDOo1pVH7KaZXaL4
         xRfEEqgj5CN0n9Hfr+moVZ0+051uJ11pRXrVI73wLK67jZ72ub6wAzXk0VRVveeAYIkd
         pp6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
        fh=iD/jl2VYHq2e+1Hr71JoViTb/kJSR+yK/jEBjwkUrIE=;
        b=Q5awj1oXDF5BtcBKovLOHBEC0epCSFn/hmlcO3rxFMLXk02cqeWAhk/ySpFiKN+DoR
         5BmqHi5onbFBFM3V6maaJO044lOaxV5tRpQ9ODMUtJX/ynL2/nsFe1OAik3k6vw7Zh0x
         X6sfe6uY1crYX6PFS+xflaschVAcHmKidb2W6u/CW+UvqzLBH7pm3L1DWx0ngNYttquD
         PyhQz6qz6zqbWHqluvWc9AQcWpvU4/J5VelUdJOASbhRYD8HlT8SG/TJ5ymFq+vmh9Bh
         q9unvD3ea4S3+627+OqWfY3uPMu6R0t2FLajumQl3XhN7D5cWk+qeaEPe0wWwIHgo5B7
         hl+w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tailscale.com; s=google; t=1796189272; x=1796794072; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
        b=ZBObFXS2Nib6XnVdNodF/S9JcWZtlnmdTUeVjAXrxWTuzA9ZldDV9VEwp37z83Y3MA
         DZxuU3YnlnwaGtlbrQQAH54rRE2paJxxabyzny73GzyIN3s6oWQZbvHs2w3G31ZON0GG
         3Ezk/guclTlDGzvRfspWQOYYVc7tpyhE/cFsRYm6KscgOFGaL4rJhh3ysFaSODqrqjCk
         ifoum03aLUVAhNs4pK1OV6sYpGK5SBEOOhAtdWkXy/Nzf92rmjCHWt9FT8ecYviO3ORO
         FCfbf66lFGlW7T9Wzip0mE4MtXZ5o1zP9j0SIzFP4lh+YlCELkTYUxFpwBelY8+gQ6mz
         mDhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189272; x=1796794072;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i0/jsXn1bnKLxUct1MXvZT4Ib8Rpqf+giq0eiiWyVeY=;
        b=Xen6vrNhQhD0beUIf+4RbA0CtFJwQ0KbhvLAgaeXqkUv0rV06wenMcLJbUg5s1S+Ty
         M1d7JaKIggr+yd9vbndurbPsORDDA53iGUAnZHf9Np3AcdzA8WfPBNu11sdToim4QdKf
         pEuWNitYhnLkqT1CcFxLCgKogglKN/g4Ij34xxRqVfCa/ofp05leWpJ/LA0NrbDevc8Z
         lqGuNJ+K7LhSRFt0MHHbW4IJEZA4WELZf3a3VCR0XejJodxt+kldLmqvcREfqWd8MUcG
         sdSxHfltvd8k9ZXvMm0z3V1C3L1G1RAci0pmLpFX9CbNJ8as2cdpG+1izk2v6aE+GU/s
         Wy3g==
X-Forwarded-Encrypted: i=1; AL+hErGIJaQorwrHLfHnbF/dC5BrXSA3lE2lp3eLnV0yJtzmTjT1uLU0mYih1thu/MWrWe7Qk7zDqtw=@lists.linux.dev
X-Gm-Message-State: APuU4Z8FoHrtXbIddVBQfdxY7pkjr8iPO8/zmPFcqKhswpnaTxOvXWCn
	heO2w6lYv11Nn4tfaIauJbk9EiE7U2Ai005PKPPWEst5OTkJTNh36vxqgliOr5F8q4iE1ZxSbmD
	ivyCB6lms6vdiUxJfgg32I5DEuuEfV1PTTjEq55o0tw==
X-Gm-Gg: AZFdTZfFpqLg2ACbTvg3O/2C631+1J7p6Z94ojDvbxIhBnLlTKjO4OhKsxTNBOQj078
	GMlEiTG5TlP14Sad/NQJXAv8F1glBW+9b7NEwMQYO9/+l8kzbacoo9FoP04Cx08/5nXTwj0SlY0
	3uSirbcBQ4RFAvyD6q8RshOC232eHrMPBjnqP5AjSeLBH3KQMRUHZWPHQ73pulc5Go1H5BxImTn
	PnKSS6jF8g6VQNNAKgm+5FKZvIpk4JeTo6wr3DlhhfgNpYKT/Ckvtga5I71RKG5FlMEwGsUBqfi
	wWGb2n2yuqU+yAFDu4HXVm9Q6dxXfl3nwuZkrzrwzeR2bjcXIxBo1yBuzdecESOHlxyPxycIQBD
	Iv9zvP+8Kbj4pM3Iz8dTUbqfOcO0cXGWvh099TDAd54eGxWN6jNiy1uOyp8BPcPdpdxhp
X-Received: by 2002:a05:6820:1c93:b0:71b:ad61:fa56 with SMTP id
 006d021491bc7-71bad61feaemr10431458eaf.78.1796189271646; Tue, 01 Dec 2026
 21:27:51 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126-bradfitz-kvm_lpi_active-v1-1-9ff28176bf66@tailscale.com>
 <86y0agx9om.wl-maz@kernel.org> <CAMkNuKA0ogr-1pkL8Zg+cS_pwsF37mL=He7V-XowhvtUpWL5DA@mail.gmail.com>
In-Reply-To: <CAMkNuKA0ogr-1pkL8Zg+cS_pwsF37mL=He7V-XowhvtUpWL5DA@mail.gmail.com>
From: Brad Fitzpatrick <bradfitz@tailscale.com>
Date: Tue, 1 Dec 2026 21:27:40 -0800
X-Gm-Features: Aa3M54pIHtLydnuFGygP1m6eqDN14Ubnbt717P0y9bgr5ICX3p9s2l0zEVGBcE0
Message-ID: <CAMkNuKBqUQfxujoOxJ5VEUCmJx8km5YyX1jFVJoDQswr2Gju1g@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: GICv3: Keep active LPIs in the LRs
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:15=E2=80=AFPM Brad Fitzpatrick <bradfitz@tailscal=
e.com> wrote:
>
> On Thu, Nov 26, 2026 at 12:45=E2=80=AFAM Marc Zyngier <maz@kernel.org> wr=
ote:
> >
> > Hi Brad,
> >
> > On Thu, 26 Nov 2026 01:42:04 +0000,
> > Brad Fitzpatrick via B4 Relay <devnull+bradfitz.tailscale.com@kernel.or=
g> wrote:
> > >
> > > From: Brad Fitzpatrick <bradfitz@tailscale.com>
> > >
> > > Since commit 73c9726975af ("KVM: arm64: GICv3: Drop LPI active state
> > > when folding LRs"), the active state of a virtual LPI is discarded on
> > > every exit. If the guest has acknowledged an LPI but not yet EOI'd it
> > > when an exit happens, the LPI is then pruned from the ap_list, and th=
e
> > > guest's subsequent EOI targets an INTID that is not in any LR. KVM th=
en
> > > relies on the virtual CPU interface performing the priority drop
> > > regardless.
> > >
> > > That doesn't hold for Apple's emulated GICv3 interface, as exposed by
> > > macOS Virtualization.framework to a Linux guest running with nested
> > > virtualization (M3 and later, e.g. "tart run --nested"). There, an EO=
I
> > > of a vLPI that has no LR leaves the corresponding ICH_AP1R0_EL2 bit s=
et.
> > > The running priority of the vCPU stays at the LPI's priority forever,
> > > and since Linux uses the same priority for all of its interrupts,
> > > nothing is ever delivered to that vCPU again. The nested guest's CPU
> > > spins on WFI, with KVM seeing pending interrupts and waking it up ove=
r
> > > and over (about 30k WFI exits per second), while the guest itself
> > > reports a hard lockup on that CPU. With a 2-vCPU Debian guest, this
> > > happens within the first minute of boot, every time.
> >
> > [...]
> >
> > This is a known bug on Apple HW running MacOS, which has been reported
> > a number of times to Apple (both directly and through hypervisor
> > vendors), and resulted in a deafening silence.

To close this thread, I heard from contacts at Apple that it's fixed
in macOS 27.2, which I've confirmed (in macOS 27.2.1). The tests in
https://github.com/bradfitz/pve-on-macos-nested-virt-fix now pass. I
now see VM firmware version 2167.0.0.0.0. And Proxmox (Debian) boots
under macOS and started a nested Linux guest as well now.

(with same proxmox versions that failed prior)

Sorry for the distraction!

- Brad
