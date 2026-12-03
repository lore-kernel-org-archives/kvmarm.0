Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324248;
	b=sO+0jOegwMBeyLf8wrGAJGRvigNrbEk7OUhJToMhmmq3D7zcDgIXp8ojzYnCShVQ7igf
	 1fhT7Grus6vKjsbm4D5gJKK/zFI7MeK+4ThOhdZo3zOstUhumHi8l2sQWvHt+yeypPrC/
	 xCEjBaZJblK8SA2OECsi1Vxw3J18s/r0OEH2POAuC+WUApsnJf7QuWIE3nlHH5eTheeYK
	 l8Srv9y9F9RlydwrXNWlwLdmSiKD7oDaWPnqXH9VkHbzyYbvb4cIdKtGV3vxCI7IffSXf
	 fm03EnXff7Ljshv+JJVgNgnBbcFhC7CSln2wpnSSK0Wm5GVaVIM3x6LPqJLznSQ8dDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
	b=lXMF1HIxbPtNjB4Rh1H75xPOzL2mwnqrVZB6esrPMOLPFjs5n/zz64tlUNz2KNVsRdoa
	 piZVvgR9rFLJipTcbCIbtz4uq8wH5HeVTHNfQQFhEP8lv7sWkV7lqbqZSa5ShQuo5udzo
	 3hoV5hr1Moq5qF+LHK5xUANQpj2WpZRVddIUhNbYgn5LfIMVc1T7zMslbBz2x5UC8RjEh
	 Ar2vlOJPDjx0QGENPhlMPPuSKG+G5qUJuriCW4X5ieVEaVtqX9gJX3rDts2VuC2h1EAoG
	 7EzOyEHqhVAENMoNqlobtvIzHeP8ng5w2A9/X8SeQoGaOtX24uC5IzC20F8+lRiJmag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U5dJSTId;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C78F606A32D
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 18:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C78F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U5dJSTId
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71b270fa756so77157eaf.1
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 10:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324247; x=1796929047; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=U5dJSTIdnafigSfj5DrfohImzkK6V2iE07XtYOVwsKwenqTBFgVmiywh687N6+LFFU
         YQQhG1Ns6KT9KCDRtiBsgO1kzLxs40gWIxTbkeUFhkBnvFixBqW802vda9O+9+lfQ5KL
         EMb5HWn+xL0ffjWwYAsV/XakCFOFBN03A+EDqA2/utKduLUlEMJt+oVlSCW/h2V/NP6T
         qFm447Bswqtl0AEMTUmfeNsLF2V/xoH3/Yvugx+Ydoo7AAvcHqNu9OZ4zecw66dI7D2r
         WVbxU1lF6cNd5xnBsQST2Clw+OQ74nXMvRbx0w0yeQo6hs8Rij74NQYEDsnKne8wp/H1
         8tmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324247; x=1796929047;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wy5V8i/NZ3RNpxlkccmFY2YTUMIrNrakQg2K6iZes8s=;
        b=ZGwVAsru321K6S5P/J9ypYuJ+WKcMRbnQwZekR9XNswZi8d5q8H6dqRwUXsZjLIT+/
         HIo7ylq479TK+sUMRy272PxMG/rargDO9DgvtuZwLu9eNvD5rnAvNrf7qzeQkAGco3L9
         IEsxRlYvv4qHLwImfESaBPU37+OqbrnONpc6Mk75pQ8dMwl66ey61Fh7s7z9O8mkACWH
         uSoOHjBWvPsSSawWT6qjIztZCXmozesdrxinajUxLSIiLPDIm1iNme+4vrfVcSlyPiIQ
         bHUkerlUaikg27OxGZqmGhyXKvZX5upmKQ7URgX77wYNSsmxcI1+L0yuLMTAoMbZJUyq
         bkdg==
X-Forwarded-Encrypted: i=1; AL+hErFKU6UIJN0/48JIEC6GdOFzksEK5+ySXf0wlCFxvm8zDeeNSp7Wi4NZGNs1WhCrmNChb51l/cs=@lists.linux.dev
X-Gm-Message-State: APuU4Z+IcyKdz16QOv9BBZnSbX+IMbbT7xuKd2yt/HDUPG9jsxY4QUUM
	Gw4j5L0gAXvEMlgZ5jWnyb55gKHWcs83iyT9nZhV1us+eHhe/ElJVodpsaHoHOZC/Z5jd74a2Ba
	n3BZAjUmpakXd7bcYWq2PbSBs5Q==
X-Received: from ilei3-n1.prod.google.com ([2002:a05:6e02:61c3:10b0:520:6d86:da98])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f012:b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71b3f10c7f4mr38661864eaf.41.1796324246837;
 Thu, 03 Dec 2026 10:57:26 -0800 (PST)
Date: Thu,  3 Dec 2026 18:57:26 +0000
In-Reply-To: <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-14-coltonlewis@google.com> <aw9vcwVL6DE1bGAV@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203185726.2214685-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 13/33] KVM: arm64: Make __vcpu_rmw_sys_reg() atomic
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> Urgh, my strong preference is that we avoid upgrading all RMW patterns
> to atomics. I'm guessing you only need this for the overflow flags?
>
> If that's the case then we should just special-case the handling of the
> overflow flags, stuffing them in an atomic that can be drained from the
> vCPU outside of an IRQ.
>
> You'd need to make sure those flags are architectural before re-entering
> the guest or vcpu_put().

Yes I only need it for the overflow flags. I'll handle it with a
special-case atomic.
