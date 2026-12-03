Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325182;
	b=MEEqeQiS2KV6nIBvJow0FThEYGTJlKBlUh+fWspnnuqL65Td2axZlZyVN8ozQ9SJxvt1
	 R3y2o4wkPVU/NzfSh3VD5lFr1L/tGOBe2mtFX16v6SVXHzcmRMC4Yvp7WDmOdOlQQe762
	 K8SsDLyetWw2fHFoiRrXEY0KGMka5BveCKajjzGe5fQ1k7x97g4xRFS8TpOHRzSoflzbS
	 fsi+t/w0pJgvxscTEnUIWPhFGiwFGrXLxJdjjkDe9exGWAuM4Z8B7R9QoEl7B8val9qze
	 UFPuwUAmHwT/M2aaVmAU0yswv6bwtssF/28efN5EZPqSdWWSysqh4FqIDS0m02KWe4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=i2EQog5sPZ6g9oNWZvlHBsTV6LY5BF0gV3A/lAVIiMo=;
	b=Nihta0T5l8dWp1CzsYjgGrnQwWqPnyJ6HQvb5qy0PucTtSzi0VLlmKyVJcpCK1OLsQBA
	 2Ak5Ywn/cLgqFqQg8cXTC+zRtdk2u/+IQLsCYtpp8e7lOJkH2xt8Bi3zWHqtrdeW28IZx
	 KlDnIBcPcwlNMQ9k50/myNs/DQXjsReH/gJlSB7sZ/eaQfUibfluRwKfB4Z0AL4GEmSw0
	 vuwNTn7197L7D3jzSgAlbrnaAtovKj23s/fqNbVNUl35+UPxaV8ldlS5wGs1TYiPdVite
	 Qin2H5y3jZGVOKf1/TZ6e8Jx4BhYamFGB+jiZRF2MOUHlwsJcVyFJvsgQqTeS5U9YEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="DUZAK/Jv";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F12060A260C
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 19:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F12060A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DUZAK/Jv
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-6df538053fcso67628eaf.3
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 11:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796325181; x=1796929981; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2EQog5sPZ6g9oNWZvlHBsTV6LY5BF0gV3A/lAVIiMo=;
        b=DUZAK/JvB3HW5tMMu74MXcHCsKZ0SD7g9YrVZ4KDMA2LsihjYYF2U6vjV0pb3Jm0n7
         mfm8g9CLvrI7kwUJcEH+2TzcMRSTunH7+wnM+Y1eryojubtSC2aPBmgfAKfAf09Vfe7C
         KeR7A9eHUQACQjtLrx74HBCT+vJuDjAwUq1KDZOCxnlhVOV+CUs3KSte0Nh+FBg2xWRV
         3PGAC4ZMFGSUFvspFGqGNUtqqPy6IkzoM/F9nq2DXLLLoVlUo7dqXCiepdN0AnP5g859
         a+haPlpEnDTyqQFSasdeqJjvGKQIKMDp2A8GJRjOJHaFhfusHmegNwRaUbA640hLLqL3
         UOhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325181; x=1796929981;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2EQog5sPZ6g9oNWZvlHBsTV6LY5BF0gV3A/lAVIiMo=;
        b=qJHFpV+bB2HDij7v3YOdl5PLKwNQ9K2LeXFGRXKNfAQBGPuDn1TjsqyhfmRyC6L8ex
         Jxv3KCJHSP3FTtp3pz/Rswy8XFKNmcHCgm7yHPnoYYyRbs61rTJNmCdWXqYywCI2wjbE
         FRJyqJgSv/ezzCbyxge8qKGiVxLRzk3v+/y0BmuCv1tlFUm2kbhVQDaZh4AKGU3vKC48
         0PrCdeZV3Lo9E56P4neSlN1cgoE9S0F8vjicXJmyLzVKOIRRXqEvGCN6St3E8N8vCVko
         ySU20v5tje5/Omde5SZHLvmgU5QD2MKyNQy8yNc35ZKo/IdocXvNHFIv+3T2ghnRHSa2
         BFKw==
X-Forwarded-Encrypted: i=1; AL+hErEwzyKsHti9DVs3hBQaCeHZ2UAyMJQ95ImOYRiq54QD+vRYlhwq3OTzz2woxCdQ0w5RF8MJux4=@lists.linux.dev
X-Gm-Message-State: APuU4Z+/D3k1co3dQAQ+Na+D8cBvaVK+bSX3+J2Q3U1YMsbTe5wIpg/5
	AK35GbPASZcWeIl7nl7mDwBiEOlxDYQfiotA3GzMFwvEAehxhsQsHhYuCoYuCOIQkQkrYHwX2/d
	RQFMztKE7hs+DV5Tmha3RPKy2nw==
X-Received: from ilbdx21-n2.prod.google.com ([2002:a05:6e02:4215:20b0:53a:fdcd:cad6])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:250c:b0:6cd:3fdc:5ff9 with SMTP id 006d021491bc7-71b395c5a83mr31735502eaf.74.1796325181179;
 Thu, 03 Dec 2026 11:13:01 -0800 (PST)
Date: Thu,  3 Dec 2026 19:13:00 +0000
In-Reply-To: <aw9wtWT-fnfK8UDP@kernel.org>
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
 <20261119185215.632334-16-coltonlewis@google.com> <aw9wtWT-fnfK8UDP@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203191300.2262975-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 15/33] KVM: arm64: Construct mdcr_el2 in a local
 variable in kvm_arm_setup_mdcr_el2()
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

> On Thu, Nov 19, 2026 at 06:51:57PM +0000, Colton Lewis wrote:
>> Construct the new MDCR_EL2 value in a local variable before writing it
>> once to vcpu->arch.mdcr_el2. This avoids exposing intermediate states in
>> vcpu->arch.mdcr_el2 to interrupt or NMI handlers that may inspect it,
>> and simplifies upcoming Partitioned PMU modifications to MDCR_EL2.
>
> Is this actually necessary? The number of PMCs is fixed for the lifetime
> of the VM.

It's not necessary. Sashiko suggested it initially but it's not needed
since patch 16 changed to local_daif_save() anyway.
