Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996729;
	b=ijh+mth1mYPhPXy491HwyyHxlo1IwZIbH/z2ZhMzj8qAvvBng5ExzYyCQe6RF13dJaqy
	 3LV7pis4PQdHVeeyyVnBIkz/6VXNEQZBxcAW+Mg9y66yV2NXW8Av9iQDkyntn2N4d8INH
	 wZg4AyGSy/+1GStvijVPZrd3CktWJ+lRDQl7EQsW0Wuw7WNJFtooSuSBmIK6qR2lR7F5k
	 5sCqN0XqsfsD39e6KRqZflpF2wl3GtMaXE/qgjmaddkpK6vDYYZ6xDDxO2F29Svu+k2gd
	 GP840JqykCebTspSm+NMW3MXQ2qGb8t0+/pjkuYKbb3XbYFVyLxe7sPIaOwuRENJVIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996729;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JMbax0SC+z0BzE2zUJWF1N4v1HVn9IXffBXitSoeSjs=;
	b=aSbdJmUwsZ3WPxD1rRkfxsZcYKpldt2HVP283J1tjU9CjSPFaJf0ZXaTVLmLmjF3daQP
	 uRR4QfKai6U6PszAw2SEwwQcO6DMQRDWMgFCAD/yaTAwDkG01Ich+mbjjYYVkXX2iwpZq
	 aGNmHPpKyJjlLwBKxSTN+edkFhbH8DU0gpJefROvFZrLKsNXE/jDQouKg7ou0CLom9whx
	 UeUKjx6cG+tExIgP7flW7hOZa2Mx4c+7mZSc8o/+kvXZVf5OSwWrHN9w1DfKayccGXThv
	 4WDBoZ/aJAlZ9gV+DXFjjotET3owVmXt3Jm2Q1j25HFHidjWayJ8g2aUusYz8WVjlcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bG+nOAzX;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FBF606A687
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28FBF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=bG+nOAzX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=JMbax0SC+z0BzE2zUJWF1N4v1HVn9IXffBXitSoeSjs=;
	b=bG+nOAzXiQ99vbdoJj+ayI2tCc65z3eJuszTk270ohnTSDXcPQVzRTSUhxCrFVQuxCgVsVrsn
	aCd8W1tO5zJIQyFGKN7P76+BXR4W07Y8K/nymp1xCV9yigcE9vGbgn3Qd7wTWaI1zZRIfal5Y5+
	vhRQ+9FxTz6oNMkMeCHqp+E=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jvHZD3dqJzKmVL;
	Wed, 23 Dec 2026 11:30:28 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 6AE0240563;
	Wed, 23 Dec 2026 11:32:06 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:32:04 +0800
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
Subject: [RFC PATCH 56/86] KVM: arm64: pvm: Treat GFNs as young for MMU notifier aging
Date: Wed, 23 Dec 2026 11:29:04 +0800
Message-ID: <20261223032939.2588-57-jiangkunkun@huawei.com>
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

The arm64 aging callbacks use the GFN to find a stage-2 entry. PVM
indexes its shadow tables by guest VA, and several VAs can map the
same GFN. A lookup by GFN can therefore miss accesses through an alias.

Return true from both the age and test-age callbacks for PVM. This
keeps the notifier from reporting a page as idle based on an incomplete
view of its mappings.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/mmu.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index c7a9cd5fc553..f27db40edf50 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2483,6 +2483,12 @@ static int pvm_vm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 	return ret == -EAGAIN ? 0 : ret;
 }
 
+/* Shadow indices are guest VAs; notifier aging by GFN cannot cover aliases. */
+static bool pvm_age_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
+{
+	return true;
+}
+
 static int user_mem_abort(const struct kvm_s2_fault_desc *s2fd,
 			  struct kvm_s2_fault_result *result)
 {
@@ -3530,8 +3536,8 @@ static const struct kvm_vm_s2_ops kvm_default_vm_s2_ops = {
 static const struct kvm_vm_s2_ops pvm_vm_s2_ops = {
 	.vm_flush_remote_tlbs		= kvm_vm_flush_remote_tlbs,
 	.vm_flush_remote_tlbs_range	= kvm_vm_flush_remote_tlbs_range,
-	.vm_age_gfn			= kvm_vm_age_gfn,
-	.vm_test_age_gfn		= kvm_vm_test_age_gfn,
+	.vm_age_gfn			= pvm_age_gfn,
+	.vm_test_age_gfn		= pvm_age_gfn,
 	.vm_stage2_unmap_range		= kvm_vm_stage2_unmap_range,
 	.vm_mem_abort			= pvm_vm_mem_abort,
 };
