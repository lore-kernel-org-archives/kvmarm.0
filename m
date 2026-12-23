Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996626;
	b=1vUpCZFhXT/s/IbcRSp+/IamcLjj5tvyHMZMypoiUw+89OjcYHKgIvYgdI7QDH6DhtBG
	 ciYrYBMVtZrbRXFYPWmhDZBrlK08m1fY8Y+NStdI60NNQ+0SF31XbxFQ0qt5z9ntMLbdf
	 6mvAvlxv4mAA+uoAb6/M9y0Jf6XPM98Vj1dKUW8sH44Ccwn2HdpJdBgnmxni6WBpsyPPX
	 JiOyLsJogsn3xFQ1LgTuLO0z9jiaDCKC6fhMQmuo1QO/jYMycHzCUNsSyVb/06lhhtbvG
	 R4opkklyK+6v5QIkz6Eab6uh7SJym5ET0FzQcqtmNO4rUcsRTbnunI4r8LtbB6+8uhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996626;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Fw7giZwBh7eqaPu246FiKJfFBJzeT1q/BODLzF230IU=;
	b=Gp4lGPu+mlg3S4SouRzasunMqbarI3JQ95SCoybMQlO3tgTGmasGqhvqF4ixFrdhiV5m
	 ECs35EJkikoj8H5bS8wq0Or5enmscPLRgObFo2eGr5pa6bSSRO4pacvzgDGtL2pwhnOYJ
	 OyS7SMZ8PfDZh5nd7+d+WArc1NE6agrZBHD874F9eQznvXxqtDuUCvevFB+WN9KoEz1nq
	 MK1xZdDQw1Vna3IUxFwYFJTCwGSkQNnjVdeNgWoiLHWFsN0GwXsVjcBwQEOvaVzuqOOe1
	 bfFCWq5PKcUoyag0/Vc8pS5e5IgXqDwS3Z7IVNFr/sn/uPMLnqsODZdJ73tVKNHe3kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=k6tzkw0v;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B34606A337
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B34606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=k6tzkw0v
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Fw7giZwBh7eqaPu246FiKJfFBJzeT1q/BODLzF230IU=;
	b=k6tzkw0v25cagwjWBt8JiMuJyOWRs0WX/8qQF/MQO+wyTHnrclb7len0bejzzv/15LEIyToJA
	ZCrlkMl+0PKgEDP9tZI5ywSfSieONp4bEerwUWHbtQUW6ZF63DAe3wwdduo+Iff0TlvyMzPuTJ1
	Hj8/7jOTyoltAzokMOR0N8Q=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jvHX25wvNzLlXJ;
	Wed, 23 Dec 2026 11:28:34 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id D2ED640586;
	Wed, 23 Dec 2026 11:30:17 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:30:15 +0800
From: Kunkun Jiang <jiangkunkun@huawei.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad
 Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Will Deacon <will@kernel.org>
CC: <kvmarm@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
	<kvm@vger.kernel.org>, <xiexiaodong16@huawei.com>, <chenlijun42@huawei.com>,
	<liangjiechao@huawei.com>, <huyuyi1@huawei.com>, <lutong14@huawei.com>,
	<yangqinxiong@huawei.com>, <wanghaibin.wang@huawei.com>,
	<wangyanan55@huawei.com>, Kunkun Jiang <jiangkunkun@huawei.com>
Subject: [RFC PATCH 06/86] KVM: arm64: pvm: Install EL1 vectors around the PVM guest run
Date: Wed, 23 Dec 2026 11:28:14 +0800
Message-ID: <20261223032939.2588-7-jiangkunkun@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk300006.china.huawei.com (7.152.184.9)

__pvm_guest_enter() recovers x0 and x1 from the frame left by the
EL1 vectors. Select the PVM switch and its vectors together in
the VHE run loop.

Install the per-CPU KVM vector in VBAR_EL1 for the duration of the
loop. On exit, restore the kernel vectors if the kernel is unmapped at
EL0. Otherwise restore the CPU's own vectors.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/vhe/switch.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 2178bdd5da05..8d6c4e509cc5 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -120,6 +120,11 @@ static void __activate_traps(struct kvm_vcpu *vcpu)
 {
 	u64 val;
 
+	if (is_pvm_mode()) {
+		write_sysreg(__this_cpu_read(kvm_hyp_vector), vbar_el1);
+		return;
+	}
+
 	___activate_traps(vcpu, __compute_hcr(vcpu));
 
 	if (has_cntpoff()) {
@@ -152,6 +157,13 @@ static void __deactivate_traps(struct kvm_vcpu *vcpu)
 {
 	const char *host_vectors = vectors;
 
+	if (is_pvm_mode()) {
+		if (!arm64_kernel_unmapped_at_el0())
+			host_vectors = __this_cpu_read(this_cpu_vector);
+		write_sysreg(host_vectors, vbar_el1);
+		return;
+	}
+
 	___deactivate_traps(vcpu);
 
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
@@ -605,7 +617,7 @@ static bool fixup_guest_exit(struct kvm_vcpu *vcpu, u64 *exit_code)
 	return __fixup_guest_exit(vcpu, exit_code, hyp_exit_handlers);
 }
 
-/* Switch to the guest for VHE systems running in EL2 */
+/* Switch to the guest from EL2 with VHE or from EL1 in PVM mode. */
 static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 {
 	struct kvm_cpu_context *host_ctxt;
@@ -634,7 +646,10 @@ static int __kvm_vcpu_run_vhe(struct kvm_vcpu *vcpu)
 
 	do {
 		/* Jump in the fire! */
-		exit_code = __guest_enter(vcpu);
+		if (is_pvm_mode())
+			exit_code = __pvm_guest_enter(vcpu);
+		else
+			exit_code = __guest_enter(vcpu);
 
 		/* And we're baaack! */
 	} while (fixup_guest_exit(vcpu, &exit_code));
