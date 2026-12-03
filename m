Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325805;
	b=TvBn8G/2KduKkYO1Nsfmsdqw4eG7JRpqHZZAwqD8S2y1R8FYozbz8AjIiA4vDddHjXHl
	 dILUp8WQS38Ie8Us2QzbsZNmHdMqT0HWSGqxHU40k0zLsMKzRCGbhCU3VjbaiLtO2ZJ9I
	 T2yVt8iYe+if2gN/UJJbUzRHxDP4nS1exmqgmnv72fM1tOu8m/+hEAXPEsaGIQx5KtmgB
	 GSc2UvWCgvPOUSwSnJQ7b9konOE0IWNkiXFmq2joUrJddQBddNJk4kBQuQnW20IO9xwYi
	 m7VitTlSB2z/od7O962tHjbOShplcNsicZpFbdcI9+5DKcrhslF5gmqvGWNW8CAR8vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
	b=EkR/gTl3SxTpW+eAM3x0rkg6QjOLlp6QjircFZXuJ9oST0qtVAzaTnD5xoWz2JVbYbbO
	 sQbiXBbwqBtvEe3WQYlDdnyg5iDxsTwrMDmuXLheM+3dQV7Wa6OrGpWASUe3WB+c5KYHV
	 EuNtTWarsyacVu9fkErI+mFIxdZy7SPcjO1D0Bxo0tJMoqUIWEtFRIL2gh/52BObda4v6
	 aHvM20Eve6zEl4AN2wCyxQ3dvfwtMHaBX7YGPVU4E0b2wVjQyhzpJ0rq4Gq4iqw8NXqjE
	 JUSkrZVP7I70r0om6ImxGJmBxk+kQbScfLexON9HfuFWl6RnwUG+Rna33PMcG1yIb3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EmFNb6DY;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A90606A69A
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 19:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8A90606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EmFNb6DY
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6dd1142710fso110942eaf.3
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 11:23:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796325804; x=1796930604; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=EmFNb6DY3Q9pSvB8KZW0M4pI7i+A7RFx65j3+r3jOL1BXH8U2IKJ3twsRqNEHCMuRs
         kbrr67l1GKh9CCkJqHUEtVyQY1cIb5DPBS9A7PCFvBm/kTjx69RFzMJdJy2FIvTR89Mq
         xx0uNPXIYYNZ//YwdKuutcmc3NDCaps+vJIF2hLWJKPzJum7gjXmkUu0E3dELobM2lB6
         yRV5qQtWLuQb8WRiJvCT6zBz74PqM/oGMd/wJFWTES6BdQNz2h6e3Ji9OzO9aSpa1Nao
         ohBw65+QttvUF6E6PaV05kM1fsBOPx5WrNzZQAKSyf3F1u8YTqdC4O5olupNMgeQ6xYR
         21wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325804; x=1796930604;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfrwpwzXmX3QZxZ2rtHi0P13TYe6fGxI46QtZvgqiq0=;
        b=2lSmxq12owtBe8X5j8WOHUMSxQBuL0iBeY4gqTFdWDSrElzSNmilXjoEB9zwi+Phx9
         A4BJl9hN+iBxwCO/j7B2XWPCCbFdCgD1VuKu2kppGePpueiNT6jcPu/nhaBUoQrIgOYU
         6zUnZtGyB18lAyJedZP0qJZzh5SrT1ZNCecRXdlt0DPMO3T3MLvFI5tSCQoCEAgPlHd3
         ee9PPuXADDsnskcjjZ92UFOGRUKbs7OOPZRUQumozcaSdb77pDc9rRhf67hb/0dvY3i/
         E3dKqqhfkzlkJTjk5lvUFI7Y3rQMVVttogTHjKn8BkmGz2C5INnvTIM6ojQm2+U0oARI
         SqqA==
X-Forwarded-Encrypted: i=1; AL+hErF9dQXqBJHi6D7OL//XEnKFnL9gWK9jgjk93xBGSxu+rxLSGQXrKlaPKJ160IGg1qxrol9kZF8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8t93YPGnEu7jAiWpO7mR079sLEgGSyOp+4A2khO1czWi+RRTqN
	BpWoqBK5mF5EYFWyRaaYjDLq+VePdDI5eollP8LO6ahZyaSXg8YKDa0jUBvdMo4FuQ45G/QTBeE
	f5lrLeLUQzxc+E2PEU09gry85Tg==
X-Received: from japw3.prod.google.com ([2002:a05:6638:303:b0:619:df4c:2d74])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a75c:20b0:71a:f235:d69d with SMTP id 006d021491bc7-71b3957d96fmr25961649eaf.71.1796325803463;
 Thu, 03 Dec 2026 11:23:23 -0800 (PST)
Date: Thu,  3 Dec 2026 19:23:22 +0000
In-Reply-To: <aw-aXyxQlurQrbuM@kernel.org>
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
 <20261119185215.632334-19-coltonlewis@google.com> <aw-aXyxQlurQrbuM@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203192322.2294915-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 18/33] KVM: arm64: Enforce PMU event filter at vcpu_load()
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

> On Thu, Nov 19, 2026 at 06:52:00PM +0000, Colton Lewis wrote:
>> +	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
>> +	if (!test_bit(idx, (unsigned long *)&guest_counters))
>> +		return;
>
> That's a KVM bug.

Ack, I'll turn this into a KVM_BUG_ON() in v11.

>> +	guest_include_el2 = (val & ARMV8_PMU_INCLUDE_EL2);
>
> We have the "kvm_pmc_counts_at_elX()" helpers, those seem like they'd be
> useful here.

Agreed. I'll switch to those.

>> +	if (unlikely(is_hyp_ctxt(vcpu))) {
>
> We can do without the unlikely() here.

Ack, will drop.
