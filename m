Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298784;
	b=qH+s03nmWuP/p5qKPapuHy1yPDPB/4fgu1QqWkJSj+HpJO67+a15JL6905iuRKgoRzE+
	 NSYG4e9XhZarvBY6oNWKSycZCwDASlwK/oSbq7DkYBpbCUZaowZu2AElBsHmrWS6cKT40
	 JfngtaLKl7gUu+4HGqWI69ESsF6RyyQm4LpBrq+nkGZPu1X+6d7CbZ/EmBn/MDL0Nr4xk
	 +Ddzyam5sqUReNQFUu6RBIwkmuxI/+52pRQXiH8bKMGlZkhuyMJABDOHrvZGkA2+Rgz4n
	 A1oR3+Gif6XnFOtIusZ+yIOsdq/gCOBHfNrtwQmpGsNj7XMHdg9FInQE4+sINwhCn4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+zud8NPV6c12YMJZHQNRGsAeOBYT/BIzEF71z+7LaH0=;
	b=X4coVe6zFLpdP1EhK2BupTToWmw2IkQN/lqdURdHUSAsG6DwZzWgAnur4mztsZN4U2Sa
	 mO/E89n3jI5D6E3yLQawetP3JxX0UkqHR42svrh0CPx01Wrvu1PcCDlwqMwlgfbeBovZm
	 Ehs4JmnusEZ+55d1Zc16I1ENJSLxgSQWE6bRUG9iv0Y0RG8zqJ+vtGRObt579C5lQZP7x
	 lqtjjcDcOS0dzSnIwZRYfAEJub8shgK778qhKxeH+i+2h7pjk+c1kp5OLbn8W4+UnMaSq
	 8yGvdgKrsW23biQwQBwpwRMMEL/Z1rtOFa/+VUbiRm8IB8iRNpu+SotZLdKM718Cg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mJlC7vXe;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF0D606A330
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF0D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mJlC7vXe
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4b9fde3044dso104009125e9.0
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298782; x=1796903582; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+zud8NPV6c12YMJZHQNRGsAeOBYT/BIzEF71z+7LaH0=;
        b=mJlC7vXeZXPf6yiuyHL/dtb7XIMr6xEdOs7yoKR487KdIhLcLZOC8GElAQCQessR4a
         52njXLtT8tjMzAdSTQ00xP/4odcOYuTTh6eLNfIeuP2O+0NBApalxTCSb23r55LdDjPc
         uBnusmQMAoICckmkR4G4XJ1P4KcY3YuTcqtx7TS+aVYu+QgOBHgv36qlukvmyfO0OGMe
         UqCDVcQfiQ58qfnYwz7S6750mYXcAv2yBcyfpFry4LHYRe23p5+M9ym9m4lB5rswU1xP
         QvSr/HyBfIvpcWIu5rDScCgr0ofuUVDSaq5O9HGmW4uJL8RkgjivKKor++EoFukC6QDg
         mb+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298782; x=1796903582;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+zud8NPV6c12YMJZHQNRGsAeOBYT/BIzEF71z+7LaH0=;
        b=m/H+9rTJlRW83U/bUEu5G4VrxpUw+GrVsLXdlmgQzXYKYlywZz4TBNQcMGvqCvjRNF
         /w9/ELD5ZDebZ3WXgLYvndo1OL7lLI9oP0mt+X48YfheOKJE6wvNOPsoJ/KWdjUfiAUS
         HUGMCB5CXstToH4ExAxJTlBMdCGl0yZI5lRurZNB+zhnZpbUj2grnucjO7pY9/sooegk
         0t5MvWHfVEpHR7wXxvU9WBBJ9CigG9QoUll8LVyx4/UaC/i9jgG0sHulkI0zKkm7rC3K
         cTSj28aq3zaf+ARh7y/Xqu4Cu7v3lZipfgiIGuR2lLABrewXIi4vFl0K7RlxgXGDAeeq
         bMMg==
X-Forwarded-Encrypted: i=1; AL+hErEJbonPgzf7+RlT/L90BgI7qeVfiyIGge9/BLWD8rYNsiBvqWg+R04+7G4nNsAaoPPS3r44lxA=@lists.linux.dev
X-Gm-Message-State: APuU4Z+VQdQNvE+QNdJ1K2zI53Twmvu7S6wYaAUHpidaf1/u410QqZKo
	x05rwdi4RMUGybPZk1iyBw41QVYv2QvTQBfr/jpzaA52ZX5mM2dUcGlBQJYbfoaESlGZNGSlErY
	tlsgmKFuuQdvDnPbBA5NElQ==
X-Received: from wmqu9.prod.google.com ([2002:a05:600c:19c9:b0:4a3:5d5b:9ad9])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bb887e220emr856142485e9.2.1796298781661;
 Thu, 03 Dec 2026 03:53:01 -0800 (PST)
Date: Thu,  3 Dec 2026 11:52:03 +0000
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
Message-ID: <20261203115209.1690207-19-vdonnefort@google.com>
Subject: [PATCH v6 18/24] KVM: arm64: Factor out host_stage2_encode_annotation()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for allowing the split of annotated host stage-2 blocks,
add host_stage2_encode_annotation().

No functional change intended.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index 90651bc5efe5..cc1579fac6b7 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -589,6 +589,13 @@ static void __host_update_page_state(phys_addr_t addr, u64 size, enum pkvm_page_
 
 #define KVM_HOST_DONATION_PTE_OWNER_MASK	GENMASK(3, 1)
 #define KVM_HOST_DONATION_PTE_EXTRA_MASK	GENMASK(59, 4)
+
+static kvm_pte_t host_stage2_encode_annotation(u8 owner_id, u64 meta)
+{
+	return FIELD_PREP(KVM_HOST_DONATION_PTE_OWNER_MASK, owner_id) |
+	       FIELD_PREP(KVM_HOST_DONATION_PTE_EXTRA_MASK, meta);
+}
+
 static int host_stage2_set_owner_metadata_locked(phys_addr_t addr, u64 size,
 						 u8 owner_id, u64 meta)
 {
@@ -607,8 +614,7 @@ static int host_stage2_set_owner_metadata_locked(phys_addr_t addr, u64 size,
 	if (!FIELD_FIT(KVM_HOST_DONATION_PTE_EXTRA_MASK, meta))
 		return -EINVAL;
 
-	annotation = FIELD_PREP(KVM_HOST_DONATION_PTE_OWNER_MASK, owner_id) |
-		     FIELD_PREP(KVM_HOST_DONATION_PTE_EXTRA_MASK, meta);
+	annotation = host_stage2_encode_annotation(owner_id, meta);
 	ret = host_stage2_try(kvm_pgtable_stage2_annotate, &host_mmu.pgt,
 			      addr, size, &host_s2_pool,
 			      KVM_HOST_INVALID_PTE_TYPE_DONATION, annotation);
-- 
2.56.1.911.g883d8bcb20-goog

