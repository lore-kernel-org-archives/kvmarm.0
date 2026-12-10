Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906170;
	b=J/b9VKfHtXPSrVQtlOxZJuPo+XeRZGoQx1i18dHWzxsjRemNiuE0MH7qoT1ROQiUTweq
	 9xYgTiD9GAdESNuu65N5ziM8wraxtQ3eqJjrzwShKg4PjdaMJTxCs7+PbyTKTeNqd+NV+
	 N3TEOwDys+C71RSOOe8PwmktfKtaTXiqQSuhszsQLlBELLe+hmuqMcsy/CYAOyUUhFjAs
	 m6MWB1x2H0XcFGyPSaAKF7Dfna87Mb0WBDrfvmPFDIpMoYiJwc/4IzfiKnv/YHOMfPCPq
	 PA0iH8E05OkCN6uCKk6rsaeaXUuaWOPJDI/CEWTl5g+LXRS2zpbQORin3R+a3WhcpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DT1NhL2aaT/eFhNLFDZUCqJsGlQxIaLpB4shYEleLfg=;
	b=pOwi2pAksMNEIlswSQwaF4GHeozQSXSk/L75FkHNvzKfYUGsLHT62jExkz1t1UK6VpBK
	 l2RX73Y72MlWVGenbkqftUUCqX6nueyphvz2ll4ODE86Mdlnig4rQP/3xme2Myl95plPx
	 4YLUrlrlzWEKeg2r0V8jhlrhqqFbzkxTeYNnSKmnlN6pD7e1fFXqr89sUj+prGlyPx4IA
	 e/OE/iIAB2G+M6M5/ZmIyPZMOOn5u07Gceluxaev8XKa2wzGY/HiSrmDdjpbHtvEAF8cW
	 zDSSgk8Tltjfh9WAOApYcauGRzqtmOiNCQ7j9QnLeaKTw+xtuvxRwF6i1AXDnuC8XUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VPpJaApz;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC37606A329
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 12:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC37606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VPpJaApz
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso607913f8f.0
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 04:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796906168; x=1797510968; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DT1NhL2aaT/eFhNLFDZUCqJsGlQxIaLpB4shYEleLfg=;
        b=VPpJaApzrp35i3Oy3VhCwKsfevrRRFgwxO7HAvFolZQg7JJFkufHXIV0Ys54fal8Oe
         yLeaSu/L8SaK3FxuRtEUAMWWHk4wvc6xt7ytj8Sr1mlZJOtKCJkw0pIHdlmJZIuotNhB
         FqdCeoPkHHsLAPhymb3pixFTLN1tND6JrItCIlQXZVn/N9ad5iGhqF1QIvJKwfHUlkMd
         uN6loxzlQXLFeahCzMLhgBo3GtNcU6Z/MIJlUEf7xEg27DuS4zYX5Arwo5y16XhgaMD8
         UoWYyp/Cy9XwRixK7y8107TUlOfSakHEILAlyW5go831Gm5DesHb0iLOInvINAVILUut
         P/rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906168; x=1797510968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DT1NhL2aaT/eFhNLFDZUCqJsGlQxIaLpB4shYEleLfg=;
        b=23dGdNSzXiurQmxNLxlLSw1S/VA8UhmlupoDbk2WB1+2PvK03ygp4XGigxOtgtgY+K
         nlAoQwMYkLzmcnwbG8wVLL8KDBQo0BTwx3Wyw8T7vgbKB7j+DxZG0Ysl6Ha5dK7rMZ0/
         1cNL3/jMlkNQcycxkSOZd9REzy95BQR5FjPXu6lse6kdD6/YYMkNcPJWnUjeEEmELPf2
         ZZoJp7fbrwPgfL0XPKrFKT6jWfpIlURXvlX8KY+c5NM94wSH5QUabgOBgahnfyam+f8e
         JTFZRjb4n5Tz5jX3fvdVwzKXvVliiP7Dib3HaiZCCy2UA2lD8iJeSqy6N1vLve23WXHj
         +iOg==
X-Forwarded-Encrypted: i=1; AL+hErE5IV+9neGeaoGEgFEaCD3l3e7pGK77PN7MxBs9/f62TBbpE8VAbxCvjsMSzy3C90kuDE+rvOw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGfGjuglpMF4xTz/SD+DLIl4lB4rMiysK+Jm82DYDe1fgEz/0lh
	ji2wUMh/UP591PdCAIKoZCTJuQ9f9C29j8DUKEfn+r6TEeiGBJbZ1nPG2k3+UQcl+6KmcHlJWfu
	4i3sLSA==
X-Gm-Gg: AZFdTZcoCh6l1iMsEl8l+FFRLKoGL2BZgNwc4SFQVfbkA/tLFY7rlG2SVvbAH4lJz6Z
	MdEaR2+QNkxNDKMDy0UJMeTpq1CuXGZTS+RNk4gQbuCg0OBlcGQLZU1FETDrWjwOiBF88JGkker
	KV75EvPxDtv9f2wljnX0t/204VvyYC2uzk9mlGpbP6jDin1b97zYGAvkDJEyi4HgUsaQyAWox34
	S5lwjJTfkqywRrTd3kgsY7rlpvm07+a8L/8T3Z/l6FZFrqCpsx4H8nl5GPHfb3dRQjgJPkkMd7U
	jnpzM0gfqdvjYy6Q77D0ipa/DiE+d7nyb0u9xJaZBeoS8nrMS3vqmb8QuknBVozEpTeyJsz5xah
	mPO3YoPRRP55BfEyyPlgCR93vLE4R8PZ5LJxqdqtwHW9Yqk3jp0I6gMzqLzltx+lH3RZn0cimHu
	DTnaUnfM1XKqhzP0v9qXy5dQMEBJ5jqKjs6JYFtzxkUQ7dRoojPFX4uNa13VfkfCnh4GNSDQQVy
	geZPvSB4mFXIqirEy/OleJWZSTUdQ4uB6vY1KDDiaCF52wiSCchZHOspD3mHd7oVcXShFhXX+Fp
	kANG5DtXgcxzgXwuuS5eQE2EDjQApfNSqXsz/NdmNgRJ3j4nxDFQsBbiU6Nb0+t5G1huQ6G712U
	QyXQVfXultvdcQuF1TkxvNg6GmBXSo8j+X90uJ6sEGrg=
X-Received: by 2002:a05:6000:2c05:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4e03a35b41fmr11075736f8f.0.1796906167745;
        Thu, 10 Dec 2026 04:36:07 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338ef7sm13722289f8f.57.2026.12.10.04.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:36:07 -0800 (PST)
Date: Thu, 10 Dec 2026 12:36:04 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <axqctLSQhiokrMU4@google.com>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
 <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>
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
In-Reply-To: <CA+EHjTzS2MLmwh5AM8PCzMvb6SwgVvMvhSFEqiu-JG+2y295Ag@mail.gmail.com>

On Thu, Dec 10, 2026 at 11:06:10AM +0000, Fuad Tabba wrote:
> Hi Vincent,
> 
> On Thu, 10 Dec 2026 09:09:18 +0000, Vincent Donnefort
> <vdonnefort@google.com> wrote:
> [...]
> > It feels like we might as well take the write lock directly? The hypervisor
> > abort path is serialized anyway.
> 
> Will do in v2.
> 
> > Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> > solution either?
> 
> Returning to the guest fixes the race between vCPUs. However, GUP
> returns the same -ENOMEM when something other than a vCPU holds the
> reference and doesn't drop it, e.g. a page vmspliced into a pipe that
> isn't read. KVM_RUN fails there, with or without this patch. If KVM
> returned to the guest instead, the vCPU would keep taking the fault.

I see, and returning an error is probably better than looping the fault as this
state is probably not just transient.

> 
> Cheers,
> /fuad
