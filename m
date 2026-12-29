Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548889;
	b=5bWb2lAKJJQzxnmGxuNbHlpP1KJOIplWEsqsrm93epZoxN658f+5zckRVRIpsYwon6W4
	 9xlS0AwXrh138gQWbMi89HaJqd7yytHnCcTo2SMhqaxJe63aP5Cg4bN9LVDkfvALt/R6v
	 uy8eb30BRLcDyevKj4rM0Ch1yphx3ITyY07L8kG6rAXPtQm55oBaoXFd2ufYW6UPrroe+
	 qgR0iOYVx40NkeWZC80wT34Ly2SWfRnH9GWmWYn+DM0k+Lnj9Muv92eoTZagASZrYcw0h
	 UxpKfcrZlVl4SZN8fc5lQjuCIw4cDWYMjwPjiid56plchk0O9rt3uAJeDJC2/ENlnew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RxBVR4PtF5GgO2/vT+GR9clXrohqqv0Bl5SVPDyx+2s=;
	b=wwHb1q2/NMMeP5lcdlmpNRGPA+VpcFXpbGMkDaYzM7gg3qfu5ZOMctvJEAPjmPxS3AY3
	 hq7ahbdriBJDL22crRjwC7CF+Rqx+Dc8VihaoxGGziZfpMnjpc+aTANSa8snZbRTDgJN9
	 ZAixk4dZhB+cEZWO+oFDu6HhUuAe4zV3rYeKeRsHvx6bCcZyF1Oa41GloEqaW2vkdBogf
	 TJEYz9T8xAKdKaqSd0ucZeIlYgqGo/P5vvkc3qLoLf1cIDqNXY1p79JILj03DwcQbc0Yo
	 fOwka8GTXaAwV6Isp1p+MC8IixX/K2weqrr0SeK6NNZVQcXsLnreL5HpI16OLZM4kyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ibj0fQLi;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF65606A330
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 12:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF65606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ibj0fQLi
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd82aa052aso50709675e9.3
        for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 04:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798548887; x=1799153687; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxBVR4PtF5GgO2/vT+GR9clXrohqqv0Bl5SVPDyx+2s=;
        b=Ibj0fQLiLokij3MYxGsHsFSrtMsyR9xF5zJwV5Ncs9KZBVUj5uz6Xqsa6Pepm6LZbo
         FYfB7opOHf/psQEr7gt4qKY9iZh7hgauItbmEx2BsVegfg6kiSTe44jtLV/P3CQ5RNvg
         TdTJvnhRmUAnNBMzJpHsHHw3huektlO5s371ar/ttBvYdehgGZOWj16EQ7kA/W1/kNw6
         eKR6UbsUf7dgjD44id3Qf2LHTiyTSYF8cptMF9UyglSPR9i9StIGi5iqEHH8g7cVFE/U
         V8IY4iYjmPSffO7sPVw34hez6NTo6DGHpEjfbwhMFNfVLw4OkgPKGTGMz+YLEgreMIyn
         L6Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548887; x=1799153687;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxBVR4PtF5GgO2/vT+GR9clXrohqqv0Bl5SVPDyx+2s=;
        b=dSQb4E6BFN3oj5PyEyKbh0W5/EaQjga2UTJR9SoZjDk5aHRKT9Kcvo1ib8BUtUmG6I
         vnEqjfYCLImQ7LvYe0QpkEv+pAXOIDRlb33pq0V6S5urxJMSiiilxnulMR1BRpnsqYV5
         GiTr/7HkArAbxVlcjn3iGV4zfEcaNsxxiB6zw/ujvYqu4UwZd8n9YYoACVNE96hBEko4
         P6+PUK9Cyv9DugnD4fztcd8opz1bncoGoflkFdk84IeqISJQycCT+ciTmVHTdUZ8Kjv7
         exyrdG8iVVC4lo9JunYchvtkJWwiVBlii5GM2J1Nj3lNGR29HeULFkN9zq7dz0OAKeyB
         S71A==
X-Forwarded-Encrypted: i=1; AL+hErGOIq9IndK+A9gHDFIQkX6StdNs2idF51F89mmu1ZWtFbznLDrSX+JwGAFEcpllxBBoDUMo/F4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGk3zmQTjNqbZYZAYyoe5DsWwB5aoiyGK6Fyf8p4VYtQjtcaAm4
	9ehhwFlXRoSH8KOwahuejmKKdy6v7r9U+8dLUAVrKxafdwalueff+I+dfV8cY8iAAerstZq4mWY
	Mjh52ejMV3ghkgQ==
X-Received: from wrvs8.prod.google.com ([2002:a5d:4ec8:0:b0:4ef:6c6f:22f])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr398408185e9.8.1798548886984;
 Tue, 29 Dec 2026 04:54:46 -0800 (PST)
Date: Tue, 29 Dec 2026 12:54:15 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229125417.3639792-1-smostafa@google.com>
Subject: [PATCH 0/2] KVM: arm64: vgic-v3: Fix missed irqfd resample notifications
From: Mostafa Saleh <smostafa@google.com>
To: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	suzuki.poulose@arm.com, seanjc@google.com, pbonzini@redhat.com, 
	shuah@kernel.org, Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

Punit reports that level interrupt latency in VMs for VFIO-platform
has regressed after
1c3b3cadcd69 ("KVM: arm64: GICv3: Add SPI tracking to handle asymmetric deactivation")
due to the new deactivation logic.

To keep this short, patch#1 has the details and the fix.
Patch#2 adds a test for level interrupt resampling that would have
caught this issue.

With the test and without patch#1 it fails:

$ ./vgic_irq -l 1 -e 0
==== Test Assertion Failure ====
  arm64/vgic_irq.c:715: !ret
  pid=292 tid=292 errno=11 - Resource temporarily unavailable
  Missing resample notification for SPI 32

Mostafa Saleh (2):
  KVM: arm64: vgic-v3: Notify irqfds on EOI even if not seen active
  KVM: arm64: selftests: Test irqfd resampling in vgic_irq

 arch/arm64/kvm/vgic/vgic-v3.c                | 16 +++--
 tools/testing/selftests/kvm/arm64/vgic_irq.c | 65 +++++++++++++++++++-
 2 files changed, 74 insertions(+), 7 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

