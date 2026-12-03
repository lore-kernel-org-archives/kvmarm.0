Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322689;
	b=3vAIRHAKvt+GW80xk2VqKDKQAWhCYkBMK0l2mFX2Q4eMrQs86fr48AS5zke8GfE/fvHx
	 JvIfzYjPWQll5Jd2q9eNScTtRrmUH+zZD04HL9bjQi0Jp8/H/OH9KhQ1eZLg2ZUUtrwR6
	 1ed12gpwHxTsB+zlEzfHEfngO2lN29qnizQkCu8s6KExp2dYEdvt36xnipDaBOjbYZwZj
	 gyaAOWN1fPWLKqB6TNu8wm7aTZJA9Z2PLIXY1dVfzpEJWJlCokspcjZ5j/RRZCE4t9aqr
	 QKLg2Aqav9dAPvHIYJCs1rHOflZX+EM2GHFCJqNuTwg8K5bXtM1F00VvO5J/08XiLCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
	b=T3CSeQAdoaxCLoZeR8gHLAx2VujO3HRi9SNwAcJ3EZ1jq2ut5GcZobXct53pPCzz37wc
	 J7xGq2WE6c6aETzb2Doos4lAaaPKtrEsJq6CEYXe30hbvJODNz5EGQuDfl+zWm+pLbzoP
	 dTsDmOtIaR/JmxcI+g69ibig4Sh1YEqOiG7h8UV68KkIeFtHDah9KOYUhRTKBjP9B/bQQ
	 fXouTpwRWv1y7Rp+NGCUqh0ly3VMVaOxnfTieeVwTwgvLz2mGUlDp12HFdbWCCyLKquHo
	 aLJx3i0JbshFeDGVxM2N5bc+9NkCf7tkMgDRXvpwyA7+PEfrxlIt1DWILwVUSeNtGQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mFSMslSw;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DC5606A336
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 18:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DC5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mFSMslSw
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-7150e6da54bso45333eaf.1
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 10:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322688; x=1796927488; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=mFSMslSwQ2W7EZwubMvXosigtJyyCm1PeQiRckiHPgEO3NQ9TaCSZb0DS2jDxWEg9+
         VpywPGkD5thn8pJ0xdS9mIsosw3oE/9x+y0GCVfozKcFfB7VaP/xEIGDKfPaAPggwRhU
         6vChuUcMVHt1O3D5nFMabbCcaD7BmrPigY+2mKJlcWRSao560AJA/4auu7Ytvptkn6hX
         kRYqfIO9rPABP4v4txPnImRawjpWz4kXGUORWcJMQf/+1R2Mw9vB7mYpIxDpdy/9j+6d
         yHSSfMRl8KZAvUGHJiw7kiPpxfywY6Z7PUo8SDB2dMfxrBL8ecyn3bXYqnxhB6iai8Y/
         Sdng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322688; x=1796927488;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ahGbymhhuiQrir7Hyi1wd62LQQx4IH1kWn6O+5LzY4k=;
        b=Ie+g4Dgm1y993OCtGaFzcbTDqWAiH/TSkTphkfhCA5uGfynC9l6A0tFtZ0ZMn6NPJx
         P30iaH1m/xhcThpxtXV1iNgdk1+575fXaz7KYFUFhZ704oOYTxfGjLbhTpELojecP2N+
         ee65FYJCWvmpzNXEnIy/VUYKUpe63vRSlhDJlhuvmfhQLLmGXUkPPshGC1d8BhMNjapq
         BBrYBAiYg0AmYK7PUo7P8QSAtcq5ID06ECYz6ymJbgNMz9hv8am07k0iolPsxflu+FJy
         G+KCZ8ciWZVD6i+u6c6X5RdV++sbAeYUd0R/fsvoss3UQQoyUmJ4Tqqadws7zSd5spM6
         OfGA==
X-Forwarded-Encrypted: i=1; AL+hErG+W5V9L+ZRBO6dHQht7IsiJ5m9T8Zqo0fyrAbKHXjT10v1x3r3CRDhqsjSGdImLDBWhFQniP4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/tvYKRP7/aASbNHeQ8rtdvcXr2tuUHt/Ibq8YuTNNbPZy1b0sZ
	Qwn5oyy5uT8kFZ7MWZFqjUcvI8fFajekIbiVN2Qg+a7JVdeXG+T/f5lijLCZvu4j83ndD6hJyhC
	1PimyzZ+LkxK31Xg3oUwcH4mp8Q==
X-Received: from jabdp35.prod.google.com ([2002:a05:6638:1ca3:b0:622:bd1a:1ecf])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:f026:b0:71b:d0b0:4d54 with SMTP id 006d021491bc7-71bd0b050d6mr7082562eaf.69.1796322687074;
 Thu, 03 Dec 2026 10:31:27 -0800 (PST)
Date: Thu,  3 Dec 2026 18:31:26 +0000
In-Reply-To: <aw9iUehGO1w7zQ1J@kernel.org>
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
 <20261119185215.632334-5-coltonlewis@google.com> <aw9iUehGO1w7zQ1J@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183126.2133556-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 04/33] KVM: arm64: Use nr_pmu_counters in kvm_pmu_implemented_counter_mask()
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

> On Thu, Nov 19, 2026 at 06:51:46PM +0000, Colton Lewis wrote:
>> As a result, when kvm_vcpu_reload_pmu() services KVM_REQ_RELOAD_PMU
>> while the vCPU is at vEL1 or vEL0 (for example, when entering a nested
>
> vEL1 and vEL0 aren't real things. The only virtual EL that we have is
> vEL2, i.e. running software at EL1 under the impression that it actually
> EL2.
>
> The patch otherwise looks fine.

Ack, thanks. I'll change this (and a similar reference in patch 16/33's
commit message) to EL1/EL0 in v11.
