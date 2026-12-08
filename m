Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771038;
	b=HJgwr1m3LEe61ee0hIkNxsetxRMbLH1vz3a+/u3JzQq5/uZStX4HuciS0KHpAzP48FCK
	 vW5y1zAgFFWSXwBtpRXOZcTGxJdEqdnCB4DO78PjNCbkFc7iqhC0d/q+VXCUkM4jnrXOZ
	 c0OQgcR3tjEBTSSPBJJvG7X7UGnkP2RWl07bYgvlX6iZSmFToBnoEwSsWYnEYH6Zskpgm
	 zhY2nJs6kxpwMWP3z6JMhvVGBnqtOTDqndO7nfMfcu3GArq45WBxTTjXOa4IeW3teJPdL
	 Mf/CFpxEjiIn0CWTevkegG9zIbbgfF4a8jm1PevHffUv/ep6F06E2OMgU73u6e/jifQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
	b=zaNpwSbX/grEUDUsWWikMlYIDMmnN2yhUYkmgcdL7KfLLQXCVdN5B8n9xq5FJRuvU/E9
	 9HUq62r5mMLbfCoXChYywW2pmXuwWcJ5hu+gFvblcjjUJZtg+zuTR2DTtL1pqNfoNB7So
	 6eGdBoF6FXiQ+zr+8zBR0EV06f5pnMcLfhI8/S01VV70xNxynByRbMVVRRRHxyEwk6BYh
	 otm0PIymuZBIpo/OC8bVY01cGFYxMM+fGjwue/P+wtnsUvRoIbqYPr6XxUrNF0JsPClZb
	 9ifDKkuIkwePByHzxqkpvKBzdy9j6SjvyYamnFcg9R4TsTBAzuRaaKrcLTMnHP48agg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqWwidUs;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AD2606A31D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 23:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76AD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqWwidUs
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-851f720d7afso140384a34.3
        for <kvmarm@lists.linux.dev>; Tue, 08 Dec 2026 15:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771037; x=1797375837; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
        b=jqWwidUsNBZrqXrT/1heYoW0JZ3vAj01I6gLwSejQOHMhgCutB6WY1wCDCyZ8jSPsK
         UtuB54cncqAL6Fz3HSlU0omt1r5H2HER5shh/jiaYi6GgccrVeLOzJGUEuk2EinagQEZ
         oXj7GV0rr49MT/GXIT3mgQeeBPGPbnjZoYBbq4vT4MoA9y6YFHG1bJZxOGTF4/bFJEOf
         7baJW+O7rcQ05kFRM9K6yR4hu6om0+iWMHjizLj5ePhT9lDS7iYuU0FshQz2HXfS6zLF
         SL4AEebD5cJFKY/qDKJhVYkMSWlB8P3xTrHN6utjvhDlNRM6jSxqitCTvqOGCmE6IiI3
         U4Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771037; x=1797375837;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=peE2uOvzaFQ8i3Fgs/Xc688UXnZasS1WRH+CkLb2h24=;
        b=unYez5BjXmBU6nIE+uLRSSN5THtq1ih8+UOgKe65ObFT7ulwti1bKZptq9TF0yNpCh
         XRyZHjfjU6G+pl4mVFDjrWPCNryHphEiYUWX0W7ip65wIyDuw6q6c4OK+5fsJakPZRtP
         Y1NOAGRD/ZsGyPQstPFw0x6cpGzfakFNxYdVasL+NLeXQD9YcIVfBHSIAdqRA+O9MJWM
         4GA0jVHv9B4NTZQXF2ZJSR1Ck+w8X6WFUsE2I6nkmteGeouUT4ccalHjRZYSBYPbRqF5
         HUN/GExfHjwoKn/f5NpJcpRW8wnFocqAu3sIsHOoOZjVpdAc8APL9MEfkgRZKh64C7vK
         JYpg==
X-Forwarded-Encrypted: i=1; AL+hErH5NVVDYAToj6W+6NSFd5WlHQL4IP/71YbnZuZghM1TzDCLi8vNaf20EsdxF4My8xQjOiflXoM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/nfrkcnT7pdTvoqWKBEObCGKIiQN13lOX77TLL48xlAKTc9eft
	Qxy4kq5NEYl41vnim3Lbdl2DPxruFpAZFMoehWKMQqCRlSjphvaErb/Bxr8p4brszYdxSpPh4Hl
	pB+Wo2JxlNMr1A27m54AjmD5K3Q==
X-Received: from jabkq10.prod.google.com ([2002:a05:6638:900a:b0:624:4683:b9])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id 5614622812f47-57f93fc05dbmr759340b6e.66.1796771037209;
 Tue, 08 Dec 2026 15:03:57 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:53 +0000
In-Reply-To: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-3-coltonlewis@google.com>
Subject: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

kvm_record_guest_s2_mapping() unconditionally inserts a new entry into
both guest_s2_mappings interval trees. Parallel stage-2 faults on the
same IPA or retries after -EAGAIN can therefore insert identical
entries for the same nested and canonical IPA range.

Check mmu->guest_s2_mappings under guest_s2_tracking_lock before
inserting, querying mapping->nested.start to skip entries starting
later, and free the new entry if an identical one is already present.

Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/nested.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 3dcf2ea54873e..29ca039a90e9c 100644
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
+					     mapping->nested.start);
+	     node;
+	     node = interval_tree_iter_next(node, mapping->nested.start,
+					    mapping->nested.start)) {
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
2.56.1.987.g2ec0ab4260-goog

