Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170419;
	b=W8W3DOdKjy/660OWVJg06I0Nat/0WBY+d5amE2+eZxrLHPnWrU2tOiEJAVQ0TwOD6CW4
	 1MnpjeMtY/1ap6S5YIVSZC0aG/Z8pgtJSiPa4fsCoFbAqFLfrScKMj/qN3tZBZvi+nU/m
	 bfDrrdWFKqjD+YB96lAA1dhe2zJZ4cBOSSosEp62ReZ2O/o4B/t9V9/FzzKdDdnTONj4M
	 q97ifjmJfbjHhBVmpMyH9EZEjv8mBrHHSETBjmXg/qHNl3TU3xB+9/nWGIGcW3M/p7tPN
	 id3Y4eemjE8iS2tl90t4O7IUoh8h7DUAb51O+tuYEjKiguQAhDOpmmpp89iw7KUbTeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=A/c/JGYwuSQv3dRm/HwovU7j/e5Kawr8SLgHyhMyp3I=;
	b=jzR5bT37Zp95SdQ7xUyKleaoPw64EnsImYIabObZ8C7w3m+GuFgwAxUgt/k1tvJDvCwr
	 8wc4XKbUm6CTn6yeHGkEGWDoQzLy8lhQKYbDtiOc+IeZLwi9s5PU6rwWeymjoyxRLUKr3
	 E5iCHApl80oClaZYd3yadGDlzj9Xgqh9WeSeAInhVb5Q6G2jeXyxCqhcrZsvs6EqPGlFE
	 x2j6vJpCPdpKlQqKYAuexjYjPuaUfbzOz44oDpZr6DuTDB8YGxmoNFzTF/r1dq8a3hKLC
	 ielQs2kmSSvdEnsSf27aKNZB/NjPSFgbX1jETWAXPWNl1ziM+gboog+SJFIXqGuDZZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gts6BBxN;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4648B606A32D
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 00:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4648B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gts6BBxN
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-45ecb9dd589so6626904fac.0
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 16:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170417; x=1796775217; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/c/JGYwuSQv3dRm/HwovU7j/e5Kawr8SLgHyhMyp3I=;
        b=gts6BBxNs6oZIGGa5V6xfLdzeJHiH6vkkX/+lCgkpiHSZtKHW7EoGcYLfdJlc4kNlT
         9HysBtl87mkqiaMhUwKETo9kGs9ST66dX0F5K1kkkHTXAhtLusLb0ZcLqruy/yqQDCVC
         j8Bn3LArxHQ0d+24lcQ4NsFyIm1y2+BeRi71BiCnhObtRWAD0ULRBRrBmGUsbUAiyv0h
         8dCjl+obnt5vzNHrALqkAZsWOsu4JlNL8RkVlp71MBPHFE6DBvPrxluSxYrnpNsVXiY+
         sZ6K2LiX6EBTev5Hg2JcfJi3y6PDYx2mu0W6Dizm13Xl0VueSCpOjHJ9yVvHIB6zjR5V
         Sehg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170417; x=1796775217;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/c/JGYwuSQv3dRm/HwovU7j/e5Kawr8SLgHyhMyp3I=;
        b=kIg1OvsUzejG4AG3nIEs8+1zMwx3JU0Eh0V5MYv2pL6BC6q6r8AAWCmzlp0QUh7h29
         gViUL8RTSgAgZJX8vW19acbq9ffTo/oDSNLpFxzKqZVdYg2ykEh3myfV88RaZ4pC7UUT
         noVd57CFavbfSMU14JZZhMlNpcmfMztigAAc5NTO3s/winmubTw191NmGwsE+9N1fHb0
         9JTXcJJzW/6ZZRGl9PbFaMh9PfcD+ulwOjua+CDnlffUga9TmPtrdldsLSwpVVCaP8K1
         rCU3kv79L/zxykqgTqq5QWyc/HRSpRrM0FjfTTAvhFmAzAEiikSu1hRHaqimuRAI6472
         ngtg==
X-Forwarded-Encrypted: i=1; AL+hErGGHBgenhBQdJmssSgQAnGhIQC3+rqAwaEeoocbltwpjpynpHbBLfwNRA1x3CEJXm+MGJRpJHQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+gZFXDqgkaKhe4hVIlCLft0WYUq0srVjLQukiFxrLZnHFZVkpd
	UDJumfaFM12J7ghnqULOUBR8rerE1ui08qTarKkfcm3jlqzOGgN8cpQTF/6BZxXeRsU1pR3LYjV
	nME70RY6JbZuj1Eys2+WrwTijnw==
X-Received: from japo26.prod.google.com ([2002:a02:cc3a:0:b0:619:d17b:3366])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:742:10b0:57e:6453:87cc with SMTP id 5614622812f47-57e6453c342mr13765935b6e.66.1796170417106;
 Tue, 01 Dec 2026 16:13:37 -0800 (PST)
Date: Wed,  2 Dec 2026 00:13:35 +0000
In-Reply-To: <20261202001335.2306714-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202001335.2306714-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001335.2306714-3-coltonlewis@google.com>
Subject: [PATCH v3 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

kvm_record_guest_s2_mapping() unconditionally inserts a new entry into
both guest_s2_mappings interval trees. Parallel stage-2 faults on the
same IPA or retries after -EAGAIN can therefore insert identical
entries for the same nested and canonical IPA range.

Check mmu->guest_s2_mappings under guest_s2_tracking_lock before
inserting, and free the new entry if an identical one is already
present.

Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/nested.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 3dcf2ea54873e..fafa7f5738776 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -904,6 +904,30 @@ static unsigned long s2_mapping_to_nested_start(struct kvm_guest_s2_mapping *map
 	return mapping->nested.start & ~S2_MMU_IDX_MASK;
 }
 
+static bool guest_s2_mapping_exists(struct kvm_s2_mmu *mmu,
+				    struct kvm_guest_s2_mapping *mapping)
+{
+	struct interval_tree_node *node;
+
+	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
+					     mapping->nested.start,
+					     mapping->nested.last);
+	     node;
+	     node = interval_tree_iter_next(node, mapping->nested.start,
+					    mapping->nested.last)) {
+		struct kvm_guest_s2_mapping *curr;
+
+		curr = container_of(node, struct kvm_guest_s2_mapping, nested);
+		if (curr->nested.start == mapping->nested.start &&
+		    curr->nested.last == mapping->nested.last &&
+		    curr->canonical.start == mapping->canonical.start &&
+		    curr->canonical.last == mapping->canonical.last)
+			return true;
+	}
+
+	return false;
+}
+
 void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 				 gpa_t nested_ipa, size_t map_size,
 				 struct kvm_guest_s2_mapping *mapping)
@@ -924,6 +948,11 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
 	tag_s2_mapping_mmu(mapping, mmu);
 
 	guard(spinlock)(&kvm->arch.guest_s2_tracking_lock);
+	if (guest_s2_mapping_exists(mmu, mapping)) {
+		kfree(mapping);
+		return;
+	}
+
 	interval_tree_insert(&mapping->nested, &mmu->guest_s2_mappings);
 	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
 }
-- 
2.56.1.911.g883d8bcb20-goog

