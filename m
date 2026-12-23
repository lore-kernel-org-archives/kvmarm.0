Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996699;
	b=mlTu3uF9gfeuNcVSnprKLR/AS4QXak3ZH+pSFx8tq9RMRScxBWmd574X1qgK+x8XEjx3
	 iu6qHz4lgX53oJXA0deJROSzSCoYhHaPMNUJ3Pf4UFM/iIKQYWaul0+XdysuDjIYdciXk
	 4DpwnHu6NU2hAwFdZuBT/XiGJxVTSYjmUPKgt5kr5xivR6lBS/GJffnQmlJnvl7r6iW6J
	 Ohp8kQIMHJSbu3DJFvEk1R2UPIHs8ovxm0yJEnrCMREqV2sez994C9uUQMa5mZIP/wW1k
	 T5eSHawzZGk1a1ga9xs+xNy2XTIj74WWTk01PxaPakBKHPPDsIbtpdmRt54AHWwf9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996699;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TUKl+AI2c2P1xGIxz/sF/8Bp4IF15pep/XUWPAo0aXw=;
	b=B6UMQ+Vvvh1Pczq9pTeURbjhapXQb+z2Ct8ulsDYSsH17DMuElARL54xfi7bIc6YU96k
	 swDvgUTag+vH7zEfhurvyf5XqrMm1ggCOS9yLU59pIfsf8Gq8NG8ZOfO0sbBwQLKYlBwB
	 7gk9M198UF59EJJ/fDshq+hxrxz8E93c+mmPPJl8SLfId89WLtQyGm930nXEFOTiAbA1u
	 sRKktrAOVOG+Kujf3KqL2V3RAV2Fnz5Gxy95wqrJBhBzsubxJSyGVh8qbz1yCA0j1s8Jd
	 Oc5QsZhrK7GjTUXp7lrqMaCeJ0LHbC6VOvUE2M2liJeTTAc8xowWDlZEwd2oqhxw9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2BYIO2xU;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACD3606A33B
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 03:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACD3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2BYIO2xU
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TUKl+AI2c2P1xGIxz/sF/8Bp4IF15pep/XUWPAo0aXw=;
	b=2BYIO2xU1JjlV1P1rPH9KC8jPGzmDVsezfCOuqCFOd2kemeXbFhD8ygnJBXmGtkabEyWSEKKU
	3NWJo+/uOZL9y5sjnrMjcJ1XPWptn+V1/QuxzXepimhf/YP46xwIBytzEdvP8G9C+pv++bCU/kw
	lUwCcFgm+ngrIGePbfzlFN4=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jvHYN1lSwzpStH;
	Wed, 23 Dec 2026 11:29:44 +0800 (CST)
Received: from whupemk300006.china.huawei.com (unknown [7.152.184.9])
	by mail.maildlp.com (Postfix) with ESMTPS id 083DB202E6;
	Wed, 23 Dec 2026 11:31:36 +0800 (CST)
Received: from DESKTOP-6NKE0BC.china.huawei.com (10.174.177.36) by
 whupemk300006.china.huawei.com (7.152.184.9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 11:31:33 +0800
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
Subject: [RFC PATCH 42/86] KVM: arm64: pvm: Use the guest counter offset for PTP
Date: Wed, 23 Dec 2026 11:28:50 +0800
Message-ID: <20261223032939.2588-43-jiangkunkun@huawei.com>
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

The guest sees the same software offset in CNTVCT_EL0 and CNTPCT_EL0.
Subtract that VM-wide offset from the cycle count in the PTP snapshot
so the result agrees with either counter.

Signed-off-by: Kunkun Jiang <jiangkunkun@huawei.com>
---
 arch/arm64/kvm/hypercalls.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/hypercalls.c b/arch/arm64/kvm/hypercalls.c
index c00b0044ef11..6691ff56e720 100644
--- a/arch/arm64/kvm/hypercalls.c
+++ b/arch/arm64/kvm/hypercalls.c
@@ -55,6 +55,10 @@ static void kvm_ptp_get_time(struct kvm_vcpu *vcpu, u64 *val)
 		return;
 	}
 
+	if (is_pvm_mode())
+		cycles = systime_snapshot.cycles -
+			 READ_ONCE(vcpu->kvm->arch.pvm_timer_offset);
+
 	/*
 	 * This relies on the top bit of val[0] never being set for
 	 * valid values of system time, because that is *really* far
