Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996772;
	b=VI6g4FIc+Q6Au2Q9LcqrmLWr9IwuZecOFCcCP4O4HgH1lXkk9vEZgLLZFwDkMuZfrxJe
	 Fw2Ae66GI5kVXngwEJLkqpqoWYikplOCdoo2AQbqJjARlGjztLkU4Eqqa4tadHW8ZkASd
	 NacmzUdFuE1LSRrWckOXS+lzUDcAalp6MTRyudesajBD0oZ+42iWmDVNgcfyE88sowu6z
	 UQcwooQxQIU9XEB7m0llz5K7+EQpDBPsRa/53sykkhTIZ4hO4jEZIQ964FWZl+OilDWAl
	 iQcPWIzSxLjHgpLF4o/DFrjwdcTPx1lTX3WgoWxdAlxMB62iysXH/42x+JQ78LrMU4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996772;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=kfohQ58VLr3kXMCs2yZmhSCBm0D3XERyTGRh25WQL6k=;
	b=OeyjXWrswxZ/GRuVpOTzigmDmlWRgieqx5AHCNdzsM29RKIYm7h2OI/sgIkSalTUQKds
	 ddmBpvjq++iDvyCU4m1cQyOdWus5a/3Z1rhWmLPd9su1Sykp7E6ceC9kSs/JoDgQgRlN9
	 z2v5X9iZQ/ykKFwi9BUjIdGd1Yl+6KrV7FkT77iZw2aHGb6i77Zmc8wN7IhsB1auNFGDx
	 yI1SjUfbj++w+c/u2Atmzz9NpkMqClxGyKB7uFyYI+3cTxxDXxXus6jZYadZT3yhRk+lH
	 TirEVPGqsJertEjONeHSDnB35O9Thw1trensuOdHSg0WP54fNst3vAEUfS0lMtqcS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2fJucsdD;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B6260A380D
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B6260A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2fJucsdD
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kfohQ58VLr3kXMCs2yZmhSCBm0D3XERyTGRh25WQL6k=;
	b=2fJucsdDnPLDib1fxJM/cknu4OsfHpwtjAwwM6/EvOfGV98Fmo55UGlEaxuC8uGhf8dskXm7l
	+Ptpl4xIlEpn8KiGan7YC+DzSLUaYbJ71aijcVa+ThNhd/wbUEsKRPjscokGg3J+iGdFm+D2gnn
	5/gby3YP4kfZp+oF7oyhQI4=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jvHb81Fjpz12LDM;
	Wed, 23 Dec 2026 11:31:16 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id BFA2D4057D;
	Wed, 23 Dec 2026 11:32:49 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:47 +0800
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
Subject: [RFC PATCH 76/86] KVM: arm64: pvm: Reduce full TLB flushes around TTBR switches
Date: Wed, 23 Dec 2026 11:29:24 +0800
Message-ID: <20261223032939.2588-77-jiangkunkun@huawei.com>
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

Guest entry and exit each flush the entire local TLB twice. The
private ASIDs keep shadow translations out of the host's address
space, but global host translations survive an ASID switch (Arm ARM,
R_QGKGF). A cached host translation could bypass the EL0 restrictions
on the host subtrees in the shadow TTBR1.

Reduce the four flushes to one on entry. Synchronize the empty TTBR0
and shadow TTBR1 together, then switch TCR_EL1. Flush the local TLB to
discard global host translations before loading the guest TTBR0.

On exit, restore TCR_EL1 with TTBR0 empty. Restore TTBR1 before
repopulating TTBR0 so that the host ASID is selected when its user
mappings become visible.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/vhe/switch.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 3129c8ee4bd8..8183b20368af 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -775,8 +775,7 @@ static __always_inline void __pvm_load_stage1(struct kvm_vcpu *vcpu,
 		ttbr0 = empty_ttbr0;
 
 	/* Keep TTBR0 empty until the table layout is synchronized. */
-	cpu_set_reserved_ttbr0();
-	local_flush_tlb_all();
+	cpu_set_reserved_ttbr0_nosync();
 	write_sysreg_el2(ttbr1 | FIELD_PREP(TTBRx_EL1_ASID, asid), SYS_TTBR1);
 	isb();
 	write_sysreg_el2(tcr, SYS_TCR);
@@ -841,13 +840,10 @@ static __always_inline void __pvm_load_el0_controls(struct kvm_vcpu *vcpu,
 static __always_inline void __pvm_restore_stage1(struct kvm_cpu_context *ctxt)
 {
 	cpu_set_reserved_ttbr0();
-	local_flush_tlb_all();
-	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR1_EL1), SYS_TTBR1);
-	isb();
 	write_sysreg_el2(ctxt_sys_reg(ctxt, TCR_EL1), SYS_TCR);
 	isb();
-	/* Remove guest restrictions before restoring the host TTBR0. */
-	local_flush_tlb_all();
+	/* TCR.A1 selects the host ASID before its user mappings are installed. */
+	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR1_EL1), SYS_TTBR1);
 	write_sysreg_el2(ctxt_sys_reg(ctxt, TTBR0_EL1), SYS_TTBR0);
 	isb();
 }
