Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623590;
	b=ugjBZDzO1sXKqNZBadQWp8w4dW9R1TrPrDQ4KNGQz5AV1riNNBRjabzTIUlSkbP/NV3G
	 yzXdjTSsejcNJIsXelJ+6DB4RDXyAo0HQn1MVVGZq+zY7PuKaPgv7RUmoK4zHUCrrJJNF
	 /9ZRWlEbxXH2/wdWolwvOOq9PXkacRpaUZEOQh/OQGfQDVQ/EZAA5ODqF3hEBugbasAki
	 urlZ6Z/7Jr8B9qBSqTLGovlK7nTzEReTr/+R/dshGYJ7OXYZ13Km1s7lsPeWxo5wcWXNp
	 OJtTUdrSDNejRqeS1hNZqh2q2CLoZFPx/syfjXDdYhxsLtd6VbBTKNnogIGE0Kt5zhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623590;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ysfi9xrtpCBaV0UCMMGA6ScSwoJY0gSLawqSN9CQthQ=;
	b=IJ74ZPeJbLNQ1dQckSWUElw+Pq7oueltYwayLlmWfyp8eNHlWyggSqHwNWaQUquV7MrM
	 G9cSMEj0IHn0caQnU4unkYT25snFdhhJYa0gIE49NXebkIluKpoWcVzzEisZXlZlbPPvj
	 L4kDCQNgo9tx9pqpUhchdL5GTicV+NBtnyVBld2SaVCmV4o/h53rZf6x2JnflaST772yv
	 H9/cefWWe5Pwlc1M6CBRYljJXVgIJMqFw3QOLtZRK9QesNlV1TdoPLtQ2LcHAsR3hVuLf
	 TSVvDSkprsnBRkmMf3GtXyPwKauSCcTDoQ/dBNqSKz+dOjPmlEu6XGvyn+rCbY+HUUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15745606A31F
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15745606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: eef6e3b4043411f29a56ed5b684f684d-20261230
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:8769da51-bb1b-436f-8c08-7393b515ab11,IP:0,U
	RL:0,TC:0,Content:-5,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:282cfe27e3239b739dedf832b7853093,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
	LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: eef6e3b4043411f29a56ed5b684f684d-20261230
X-User: heminhong@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <heminhong@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1690194560; Wed, 30 Dec 2026 17:39:39 +0800
From: Minhong He <heminhong@kylinos.cn>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhong He <heminhong@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] KVM: arm64: Validate the host vCPU's VM in ctxt_has_mte()
Date: Wed, 30 Dec 2026 17:39:29 +0800
Message-Id: <20261230093929.528614-1-heminhong@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Under pKVM, a host vCPU's ->kvm is host-writable, while ctxt_has_mte()
follows it through kern_hyp_va() and dereferences kvm->arch.flags via
kvm_has_mte() without validating it first.

A malicious host can therefore point ->kvm at any address in the hyp
linear map: an unmapped one faults at EL2 and panics the hypervisor,
taking every protected VM down with it, while a mapped one lets the
host probe bit 1 of an arbitrary word indirectly through the TFSR_EL1
save/restore decision.

Resolve the VM through vcpu_get_kvm()/vcpu_put_kvm(), as already done
for enter_exception64() by commit cf533b4d3630 ("KVM: arm64: Validate the
host vCPU's VM before reading it under pKVM"). A loaded (protected)
vCPU resolves to the hyp VM directly; an unloaded host vCPU's ->kvm
is read once and pinned, and a pointer the host never shared leaves
TFSR handling disabled, matching the enter_exception64() behaviour.

Note that this helper runs on both the host and guest save/restore
paths, so a non-protected VM pays one pin/unpin pair per call, whereas
protected VMs take the hyp VM fast path and are unaffected. The sibling
ctxt_has_*() helpers share the same pattern and will be addressed
separately.

Fixes: ea7fc1bb1cd1b ("KVM: arm64: Introduce MTE VM feature")
Cc: stable@vger.kernel.org
Signed-off-by: Minhong He <heminhong@kylinos.cn>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index f033b6ff077b..7ab3b6df23b7 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -7,6 +7,8 @@
 #ifndef __ARM64_KVM_HYP_SYSREG_SR_H__
 #define __ARM64_KVM_HYP_SYSREG_SR_H__
 
+#include <hyp/adjust_pc.h>
+
 #include <linux/compiler.h>
 #include <linux/kvm_host.h>
 
@@ -79,8 +81,14 @@ static inline void __sysreg_save_user_state(struct kvm_cpu_context *ctxt)
 static inline bool ctxt_has_mte(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu = ctxt_to_vcpu(ctxt);
+	struct kvm *kvm;
+	bool has_mte;
+
+	kvm = vcpu_get_kvm(vcpu);
+	has_mte = kvm && kvm_has_mte(kvm);
+	vcpu_put_kvm(vcpu, kvm);
 
-	return kvm_has_mte(kern_hyp_va(vcpu->kvm));
+	return has_mte;
 }
 
 static inline bool ctxt_has_s1pie(struct kvm_cpu_context *ctxt)
-- 
2.25.1

