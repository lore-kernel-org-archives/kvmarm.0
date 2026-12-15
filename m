Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374011;
	b=0mPbgQvL72t7K4j1ljF1YvGpgfTM5IFGA/b7FBnRA6KhuZuQ3xGlIIz9KLTj1dC9FiI8
	 O6NsGLGndhsSeD2psKzPr38INYjNf2sGwFVyh92RACQr+tBsT6rRx4pBe5oTxkM2OXlve
	 gUTTh+5abaRzyTmDChnAtk+mRYW8iUJ+F3OQgXR+zwnPQkP8tMQ/heost+0TUEthmlGan
	 AzVt44I/QFMXMSpOjsjLTwEaawauVzAXJY7FRacB1IZQVqHOPj2S/8RCWoL6ggG1xlHck
	 RzLiu+aN+6UYoSZSEf1Iqjc1BxynpDA3Vv1jnNIXPs5PwBUVIQ6e7NvLX6Q+2+W281A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
	b=MxJZ105mwdjaeYwA8kxVfVyYibyyVbyGl5rsgYz9RHkflfl+ZBHD0vARXafCFGbkiNp4
	 k/nppzYK1VEyaVqnKO4KmgWsf8i432BpzVCD3dWV5uuxN+L8b3o/auFfOmuDpGqX19iQ7
	 zquoohveGvcRehne+OxArCMJaLqd4HbeWinSJeNmghqB4W3lcjE8qJFssosHdkKd9lPUV
	 uf2jbnL55ZUNa/Y0FGscTtr1d8nJcWsp56cXN/BiRP4nSzdYL5H2AMVFp1JHhsaKTLIE6
	 6WRgnieKbFFig22YkvfWxHs+oIEyYWlzfqSC/8ULgPvmZcfozHVpNGTgsd3mA5JnwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cYVxh48z;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12711606A324
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 22:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12711606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cYVxh48z
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-719112c89f1so1637784eaf.1
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 14:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374010; x=1797978810; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=cYVxh48zS+VXkPPQL5pLs8y3YvZET7eD747BC/6DnTEAOFm9wbbMlRm4FA4BfkSdyQ
         DdWmM6XSCn2EU2BhduamrDMpMjy6QpUFKe2PYtwdukNoPhGYg40VlVm0oWceNof7aAkF
         tBMYZtrLcotcqbAlZXNTXNS9JJ/I01PzkAG0kCWMutcpJyBR3FS/Z3StGQivLR8Y/Eb1
         nJzk1K2UMlomVNYMNIqz3NbqPtVeg5UWO4y9iFhgK7F63HMbTYWklipfB1FrdgDKir9V
         agTkKQMnUUqQH6oy8g914kzBre7ateg1LJhQwxPuz7Np61v2K/XfmbNsy1Yqty7hn0HJ
         JQYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374010; x=1797978810;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GNrZmYEMO9Qn7Qfoq57UrQonitLkBxqCEg5QJWotGM=;
        b=d8GCj1jvGXefcJwK8gSZXfaoo2AmsCbEppt7uV7bVN7dloYk3ezHvKKnG2l318Ukf8
         fe61pFuEk3Ohyb2CPshZfVo66xtbXv97mkXiBnKz9BUwoZpy+DXJeMfGrDQlXVbfXmoF
         IyB9Y1TjP+GGTq48kQlhZrzFUHXzdVJxx6/L0gZf2LrIUpWTn58UnJf2HMt208kKuux1
         XtCkk5SkTTL592hp+LTmtykubYP41T4moU39FHOuMRZMOzCxFTlHkOWB4aXZjKAQwyd0
         BgH+tF0Oh4wkVrsn7bzP9e/2siNOx+9YCxTBLvOBx7/PwvESbUaySGB1X/JPLgZOy4Ze
         TcmQ==
X-Forwarded-Encrypted: i=1; AL+hErG4dzCFjL41EEfSyBnSDEwg9qlr0huUUhG53LzLsGBbfZB9pjQRHSRtTZHpXbs+6nxpqgZ/1N8=@lists.linux.dev
X-Gm-Message-State: AB4q+uG/kuAu0TsLXp6gQJLhtdbeLa5aHcLKeqS29HLFhphFUcRZWZv8
	u4RL/vCkBfWYr2ElESldCqhfifo68mX4yPO+7VAi6RR2Ujeka41ASY5N2rZ9f2eVxNbLdjfg7xl
	KCeyk8q4if7zYmQTdE31Zs0Yw5w==
X-Received: from iloo16-n2.prod.google.com ([2002:a05:6e02:6110:20b0:550:139c:f3a2])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55d8:10b0:709:f34e:e466 with SMTP id 006d021491bc7-71f6e9ce4admr449846eaf.88.1797374009723;
 Tue, 15 Dec 2026 14:33:29 -0800 (PST)
Date: Tue, 15 Dec 2026 22:33:29 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215223329.2819879-1-coltonlewis@google.com>
Subject: Re: [PATCH v11 00/31] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I see Sashiko got a pickiness upgrade. I went through its v11 findings
and found several real fixes for v12, including FEAT_PMUv3_ICNTR
isolation, downgraded guest PMUVer trapping, ACPI hotplug cpumask
handling, perf ctx_time_freeze, dynamic HDFGWTR trapping for untrapped
PMINTEN/PMCR_EL0 with pending overflows, and hot-path overhead
reductions. The FGT indirect-access and HPMD warnings are false
positives, and the emulated PMU HCCD reload item is pre-existing.

I will queue these fixes for v12.

-- Colton
