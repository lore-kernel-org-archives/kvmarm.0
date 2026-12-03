Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298779;
	b=MvzUOTFSJpgnRyakb6zok1C8ayjl0rMT6QWvRkwduCUIUaCdN9CqeqXht77GsI/inH/d
	 J6ojPYqMJH2L2KPQqGwWPT+SlNsj7Yb8pRp+idmviauMjGiCcJekeH6tBni0yzPP9UI4v
	 lpgoKJnGhrClK6ye61sc6O2ALlffiEnWq/npgmxlbbnlvF1RmKLnilF4HxXFB2L56loMz
	 o9I7EB/iWw0yreebOWfIo/sojINU0YDE8Y+4Nile90OtlErzzRoAf457PmsUlLlQKouf9
	 JN0iuPv5hVWVAz6knkhngrHK30B4IkNqROe3xUdbQBsIDRWRNBsriXNUk0br9BSSktQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=olgXtKMtyzmiUFf2qqoousUeyucg+huG0bJ0G0BAXDs=;
	b=C9t6LUxCcbxmBf1fEGnpM7yZhFV72LnBMcu7btHiy0eD78ArwwRjgWRpA/vVmyrQSBR3
	 iekZEcPcOveV6GnNkeBbULKAsv0mdWf4mMXn/orV/v6erUPp1eoQNP95yotNvRsXpNIn/
	 FskS36rDNCPuXiUmiVcWwHoJQev3uTmV/MynLvlzqgA8QiPz85S1iN1QiYSdnwIXxElRI
	 GapRjIkTY4gEt/hStPuKpP/zTsn3ULtxD+svSmGu8v4otx2o4Sjz+CQZtitELD585O0rP
	 n6bjH+MApfza54sqg/LAe90fXjIsDgyvH88Xreujz9+JlVuO5/ARQFrEWrwU/Z1BpkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QJvwU89M;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF17606A322
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QJvwU89M
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-490c1867460so7474285f8f.2
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298778; x=1796903578; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olgXtKMtyzmiUFf2qqoousUeyucg+huG0bJ0G0BAXDs=;
        b=QJvwU89MZmyEqDDsok0NVswJQnQSA1/80AEYF8upLyTykPaH1CZ5DQyYOVYxQIjRCy
         8ZstDP7A68o3/d8dOE0YDU+5hdOTAxqsbME1PVXBKwrH1ar/preAJwv8SKjf9T7sHo0l
         a4IwlBmA1TeBnZnJ1yW4i9EpOq2NHJqMYp3+Bt1Xif3XzBZ5G1X6UxBV2mg4eP7eWaYC
         fw602S4Lfi0FwFT9++pf8FRNn8/wNx6h/iSM8Xvy6XEEOduLm36ubDQzykUl1oyoPLAR
         R7WJlvS/IvO+Jd+zxYKfR4i1jVn99tSru+RMU+mt2moUHjr5ZmL5T17TzcN0NDO9834h
         l6jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298778; x=1796903578;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olgXtKMtyzmiUFf2qqoousUeyucg+huG0bJ0G0BAXDs=;
        b=rYhqfukhvGC6UiBYYBsI50AYgp2MLBV460xcvgFpDFqhAfL3K73/38bCnmgRdAJhR/
         kPQ6ntB5oEXxS9K0fBMxu29YMvRxGk94I8/JiBe+rZRwzGKeG5voKBvBqRvV2Ntvggj0
         9nOlwT++XgwyqSTfhmpfnAO227x2kL0sA9dNTgZ1iwo+O7as9ptAzP/f9I/BVE95+VYF
         qFI1Co4OwujTHgl2J8qpLW62TMzOWrzANyt9HqkJkhvo7tvTBJJcC2bhKZj0d1HcnD4x
         Hes4ucq+zo3ewkb+jT8KoHP/SO8gemEJ4q1WuzrQbckKU97OxHetlDs/fgP2GkPt4NI5
         ry/g==
X-Forwarded-Encrypted: i=1; AL+hErHvFl4G/jSIeJtu0Dq3u8K3bn3MjmQOmhqJmoyVq990ljLKd85JPECUgbbHuTxQE6n36GUZb3s=@lists.linux.dev
X-Gm-Message-State: APuU4Z9sHA9dFfb1JNZ6C+Y9GoMdovdxBAQiI9tdyL03yggB7wpFkZwf
	vtFsGIfP18P8W6piKZXZQ8O91d2YAApKNu2Sa8v5g4MLvTkyVJkuta8ahiiODuDr+LFrkrg4TnS
	THBgb4AwV+UUlf30Px/AMIA==
X-Received: from wmbgz8.prod.google.com ([2002:a05:600c:8888:b0:4a1:989a:a866])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1d29:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bbe25cee86mr26665015e9.32.1796298777754;
 Thu, 03 Dec 2026 03:52:57 -0800 (PST)
Date: Thu,  3 Dec 2026 11:51:59 +0000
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
Message-ID: <20261203115209.1690207-15-vdonnefort@google.com>
Subject: [PATCH v6 14/24] KVM: arm64: Handle huge mappings in __pkvm_vcpu_in_poison_fault()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for supporting stage-2 huge mappings for protected VMs,
allow __pkvm_vcpu_in_poison_fault() to work with PMD_SIZE mappings.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index da5aa3bbca72..f68384dc822a 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -994,7 +994,7 @@ int __pkvm_vcpu_in_poison_fault(struct pkvm_hyp_vcpu *hyp_vcpu)
 	if (ret)
 		goto unlock;
 
-	if (level != KVM_PGTABLE_LAST_LEVEL) {
+	if (level < KVM_PGTABLE_LAST_LEVEL - 1) {
 		ret = -EINVAL;
 		goto unlock;
 	}
-- 
2.56.1.911.g883d8bcb20-goog

