Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996683;
	b=UkJSoGDFUW5Lw8rTrWEUOfIO0OjDxvVbT3PaSv/GtQiA905R5R89gqGYDbeNs6a6oq4K
	 W4WvxQXmmmdNnel5Tsnd/qWqsMGNkZAY5BOWIrFkMnCFBshd2UfZMLGnc8TpUsYEWHih+
	 8oKcd6R9+8WFVZorCweXYGuZ6+Z9GFV/zXfG8Xhh82zzx01wOoCkYvxnrKgBBymwmwX9+
	 qrKydnsPiy3639KgZyujRWb06ieHyw3ajtuRITg7eV6B+DyIGExFBlhsVWoLhzDSzTuzH
	 v3hNbZY1gWw5wUz203mmi1a/3YQg9q/4kPk0qoQ3cdsrEUQPv0noKRX5hnLPi4g17YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996683;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=i50WbrTuMcQGgN+ELL5jXzf8f7u7PnVA/MdH3humXmM=;
	b=ab3G8yVxRWrxe49PLDsWlwSE3+A5QJcAU5DoYyCLq9G9CX7VvDhqdlEU8EXR0tr19t/y
	 iehHOE9sxDbkZMngb8yFdzBt745cTn+tXdiDC+53nTK1gxjKHo8SnXP0wFBq5547kR4em
	 9dFZzqRBEyFeRxXX1oc6u7stJrDGhV4Oemk0JY3D3Ue1WjEZ5t+OcEtoSVuJn7aYA8iSp
	 FH2RG6ynk9X1NPYqsgCEJWBcL3iJCtNyvCPyeZoF9Hs6Foa91e7wGIKsLqzauy1f/BlRZ
	 5fOrT7rWIhXMB/E8MiEKwjf2K3tHb3bUySGtRfWFAwAeIHsV2IQbUizFcF1eGA2l2cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kV+hP46+;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4EA606A333
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4EA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kV+hP46+
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=i50WbrTuMcQGgN+ELL5jXzf8f7u7PnVA/MdH3humXmM=;
	b=kV+hP46+/18An4s1kOI8c63LrjDi0q4LJKFNUikt3mRcAJeeLk5MfHhfqfpltXDKPY0/up2B5
	L9imvgWkiBi7Il6yvVlVuWOeW/CqLl6VPOhkxSR29peUrQmvaflC+a9NzfrZw52IyOzDgBam2s2
	b7tHZvElVTZtYpJOl2nA90I=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYM5K7jzRhRy;
	Wed, 23 Dec 2026 11:29:43 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id CEEC44057F;
	Wed, 23 Dec 2026 11:31:20 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:18 +0800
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
Subject: [RFC PATCH 35/86] KVM: arm64: Dispatch pending AArch64 EL1 IRQ exceptions
Date: Wed, 23 Dec 2026 11:28:43 +0800
Message-ID: <20261223032939.2588-36-jiangkunkun@huawei.com>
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

From: Qinxiong Yang <yangqinxiong@huawei.com>

kvm_inject_exception() silently ignores pending AArch64 EL1 IRQs.
A software VGIC needs this path to deliver an IRQ to the guest.

Handle EXCEPT_AA64_EL1_IRQ by calling enter_exception64() with the
EL1h target and IRQ vector type.

Signed-off-by: Qinxiong Yang <yangqinxiong@huawei.com>
Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hyp/exception.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/exception.c b/arch/arm64/kvm/hyp/exception.c
index 8023d30579d0..f8b69fc011fd 100644
--- a/arch/arm64/kvm/hyp/exception.c
+++ b/arch/arm64/kvm/hyp/exception.c
@@ -320,6 +320,10 @@ static void kvm_inject_exception(struct kvm_vcpu *vcpu)
 			enter_exception64(vcpu, PSR_MODE_EL1h, except_type_sync);
 			break;
 
+		case unpack_vcpu_flag(EXCEPT_AA64_EL1_IRQ):
+			enter_exception64(vcpu, PSR_MODE_EL1h, except_type_irq);
+			break;
+
 		case unpack_vcpu_flag(EXCEPT_AA64_EL1_SERR):
 			enter_exception64(vcpu, PSR_MODE_EL1h, except_type_serror);
 			break;
@@ -338,7 +342,7 @@ static void kvm_inject_exception(struct kvm_vcpu *vcpu)
 
 		default:
 			/*
-			 * Only EL1_{SYNC,SERR} and EL2_{SYNC,IRQ,SERR} makes
+			 * Only EL1_{SYNC,IRQ,SERR} and EL2_{SYNC,IRQ,SERR} make
 			 * sense so far. Everything else gets silently
 			 * ignored.
 			 */
