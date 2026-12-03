Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298771;
	b=oJ4gp+PkCw01FhI8+8V5R5+zllNrbFdJAMDgx/Ax7l7AcOZRv5LvPlJWbDmDwSU7kDaX
	 hb99oTD0SWgVqKWVFuriK7il6WanCgNKlx3akW2dLCVvPNrMvY3ubJ5Lx4jOhKXebQjNE
	 R5JOk3/4t8Ven0MTbpWWHluIG0t8x3WxBHHHwKH51geNvlQtYb3NHochtUAMPvErT7GoD
	 a1HU4SdgVmSMu8H+dThZ0nPt1+oCkuSzourZrjIFbsOWRq/C6j7q+auoVVEODDx59R51Z
	 3bBF6SbzwKuOEcBezoy/BNfdSURQfB3gdfWuEwdfCLtcGnIR3gSkZh40mlalEbYxlNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OVp4Drp058nOOK/ievD8PERZRy+2jIRLdc5kut+goow=;
	b=TFBnUswJbPRPs5V063CLZU7krQ4RLRnuGENBxgTZCXR1SHnKgr63EkjdWy5fAjy2MP9P
	 JycgPtBG6Ro7dKx2R1+QMNVnBMCyTCq13DO//8hrB1bNsKvdbZShtf494INbUpbdJWktO
	 gwFNS09koln/ERB8h271VWcasBAtynt92Hgb0Q3MH3WnQpw4eYAQxY0j+GIfU9CzS70jC
	 yKpB9MlMftH6xgTqYKIXo1My90D7joPXNVCMEoIhoce8VKbgGj6YItQ/pUTcMA8/h9LNK
	 MI5Ybhb+XabnqGA36EwO/GV6iR7zwDbe2O6TlKRc6NGOCIqCJGfXwtyFAGu1+0pSJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dut82JVV;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B67B606A322
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B67B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dut82JVV
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a4654add56so98783345e9.2
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298770; x=1796903570; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OVp4Drp058nOOK/ievD8PERZRy+2jIRLdc5kut+goow=;
        b=Dut82JVVoTzaY/EprwTg9ajUbitM5l6wzDYI52dv3g3STwzvS/jpdh4zmujNBkM0wu
         JDZNdPvvdy1/criEG2cvlHtD5cPtLN2qPnAu0hwQ89Ef+kgmIQTc0Re/iFey1diNevCS
         MrSl0pCwgWoiqdNiI2oXk1WbrT2Vc5QG+3ci9/jHSTXTmkAq3tCwyKweL7P2Z7uIwNSU
         vHf8mvaRRwOXr3hQePJGW8SbzJLlHfwS1XX8eC0AUmk3kE7jaUK23oAkFAj4bDp6NgK/
         ZoocEtQV9PkAfpfJjHgmVbsdC8THQyd4eyIbkxHtXwOH+qjossu6HV/eYQCIRzv0pnkW
         oOHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298770; x=1796903570;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVp4Drp058nOOK/ievD8PERZRy+2jIRLdc5kut+goow=;
        b=PMVAFSBkKDHt8YKu/CXQbdeKXtUzYF6EQGY50YjgkmgzwY/GoQPk7FFhUdh0JyHlLw
         qoJcX/CenK6vKUZYaes0A2y/7dSUme58hFkCe/qaw7g+SNYKKY/0QzHp7YkL6MK6YIrf
         S/7GRsabJi209/e2xocr/ZBCOPv/8j+z/hwDLxIbA7ZmtP3eGHRijD1umwKscOXZKOUA
         nmT6ZRls+J87Ur3QohXKTdHmriG8/CSKqsfY91q+xOUWINhNZH4D63vUj/V8EKxf4ldF
         sBW5UkeWX9pymOqEgx3zCCJpELQUoglPsekTVymOpBbmyJmtA8qu/px70ZelrwCPkOMv
         TVrA==
X-Forwarded-Encrypted: i=1; AL+hErHJLo+soUlQizAKAuT6pRZgZab2bCDuPiZfW0bUbixnyIGUKIVSqrzh0IaYYtXyAhEK6u2jZVQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+TF7CqQUSLBLwXTZmSatJW4bOVBOkjJI1PCp8Cayn0vbA6QuLU
	zJkHye2DCq8sWmSx5fBc6IpanAlP6v14AZw1fuDZaSopn5mQRP4x7wG5M6ugR+hZpEKeIswEwfW
	yuexTCy+sPh9Cww0TXsb+Iw==
X-Received: from wmbef18.prod.google.com ([2002:a05:600c:6612:b0:4a1:dfb3:2e66])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:530f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bb88811eecmr806852015e9.14.1796298769511;
 Thu, 03 Dec 2026 03:52:49 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:51 +0000
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203115209.1690207-7-vdonnefort@google.com>
Subject: [PATCH v6 06/24] KVM: arm64: Reject zero-sized ranges in pfn_range_is_valid()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

pfn_range_is_valid() validates that a [pfn, pfn + nr_pages) range fits
within the physical address space, but does nothing when nr_pages is 0.

Luckily, there's currently no existing check that could be evaded.
However the pfn_range_is_valid() should make size trustworthy and 0
could be problematic. Explicitly reject 0 range size.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index 8d5bfae67396..385a7ed12b3c 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -400,6 +400,9 @@ static bool pfn_range_is_valid(u64 pfn, u64 nr_pages)
 {
 	u64 limit = BIT(kvm_phys_shift(&host_mmu.arch.mmu) - PAGE_SHIFT);
 
+	if (!nr_pages)
+		return false;
+
 	return pfn < limit && ((limit - pfn) >= nr_pages);
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

