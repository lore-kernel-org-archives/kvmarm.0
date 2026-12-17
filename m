Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507556;
	b=lBSj6P4iMdGqymnydhnlsUhVsdysVDnWwDaGNptSq+DoWF7nhR/bJlvpxzghED6hDJvJ
	 SdWM5dxsHp2tWiGj6uT6Nu2folJQ4o+31HqmOi/i0NFclBo4ZNA5nL4mFjfOXfMY46wWx
	 AC5ZKJWsa0FrOpwve1cjjUeQFmK2zziP0p8Ryf1kp5u4/TJpV6Ts+vq1WsOcT4d+IbSDg
	 uqsT3ZerFTym+ZkhuGZcOjXYE2YJXzskCjYi5Vvu51GbQDFMvxn/W0rptSCgpG5QFjLKi
	 jEjqPRNjTCcfzf/CqFpeFiV94cyElnF8DUHLGu+jaCkUfvfCLmLH7dHch7BrwscLTHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507556;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=3cfts6Hd7ojRPPN3sFLt51/Y9MMmCPJB6kMgb5pUxgw=;
	b=5J/OFg9HiUyzcSPdCn/G3T0yzLYxi4yqFFtHMPtDvyGxXnGFK0wYZF+dItthyvwoHCKq
	 4X/9lp+CfDOO7zxZdYr7CBTZ91PrOCPxM093D+wnjVfbckW4v3i8rQkkPKoX9NSdDWBpK
	 7EQeM6zHBt4ObCd+C7fCRZq81BpWKxJN0ioPOq9ufPJHh3UkYi+vfQL+IvOs7jQVaLv0p
	 fPDrB4TFkUL6egU8gbcqlXSF4gXjBRfgIm0wyNu0owsOf2sD5TqL+jSijHZYGseTd+TM3
	 rDsOcoVddbMbVvEMb+JjzGzIkaJhOhG+ZcuQlNjKagY2YJSkbyrGy8RQavbCE3+eAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MIdqdFY+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D2FD606A33A
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 11:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2FD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MIdqdFY+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 56F0019F6;
	Thu, 17 Dec 2026 03:39:12 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 82EE93F86F;
	Thu, 17 Dec 2026 03:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507555; bh=QJ3fXWethcobR1DPfkQFJaGo6VxGrAaTWemVU5v+Cj0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=MIdqdFY+ppfQNW3q0BoTUnW2jb/vcgGqSsxUPEoTOlsGUzeHZ8c8jb0i/mOQ+J6r4
	 j4pSiiD3KVpZjeQ0BkkOJnDNEDFSAF+3gDBAF/x6xpQBhCI7pzBrztfYCRrOzNR4zB
	 /yi6mBwXDuVjavQ7wKfoXB0B/+eJ1nQrw9JejLSY=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:30 +0000
Subject: [PATCH 03/10] KVM: selftests: Check VGICv5 IRS PA range
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-kvm-vgicv5-fixes-v1-3-4e187e919e8f@arm.com>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
In-Reply-To: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

The IRS reset value and the PA range restored by userspace follow
the same KVM address limit. A regression in either path could let
the virtual IRS advertise a wider range than KVM can support.

Derive the expected IRS_IDR0.PA_RANGE from KVM_CAP_ARM_VM_IPA_SIZE
and check the reset value through the IRS register attributes. Try
each field encoding, checking that accepted values read back as
written and that an out-of-range value returns -EINVAL and leaves
IDR0 intact. Restore the original register before the other
attribute checks.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 tools/testing/selftests/kvm/arm64/vgic_v5.c        | 39 ++++++++++++++++++++++
 tools/testing/selftests/kvm/include/arm64/gic_v5.h |  1 +
 2 files changed, 40 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_v5.c b/tools/testing/selftests/kvm/arm64/vgic_v5.c
index 5bf7d99d29147..46af291b231c5 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_v5.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_v5.c
@@ -1099,6 +1099,43 @@ static void test_vgic_v5_nr_irqs_attrs(void)
 
 }
 
+static void test_vgic_v5_irs_pa_range(int gic_fd)
+{
+	static const u8 pa_bits[] = { 32, 36, 40, 42, 44, 48, 52, 56 };
+	unsigned int limit = kvm_check_cap(KVM_CAP_ARM_VM_IPA_SIZE);
+	u64 idr0, val, readback;
+	u32 pa_range = 0;
+	int ret, i;
+
+	for (i = 0; i < ARRAY_SIZE(pa_bits); i++) {
+		if (pa_bits[i] <= limit)
+			pa_range = i;
+	}
+
+	kvm_device_attr_get(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+			    GICV5_IRS_IDR0, &idr0);
+	TEST_ASSERT_EQ(FIELD_GET(GICV5_IRS_IDR0_PA_RANGE, idr0), pa_range);
+
+	for (i = 0; i <= FIELD_MAX(GICV5_IRS_IDR0_PA_RANGE); i++) {
+		val = (idr0 & ~GICV5_IRS_IDR0_PA_RANGE) |
+		      FIELD_PREP(GICV5_IRS_IDR0_PA_RANGE, i);
+		ret = __kvm_device_attr_set(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+					    GICV5_IRS_IDR0, &val);
+		if (i <= pa_range)
+			TEST_ASSERT(!ret, "IRS rejected PA range %d", i);
+		else
+			TEST_ASSERT(ret && errno == EINVAL,
+				    "IRS accepted unsupported PA range %d", i);
+
+		kvm_device_attr_get(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+				    GICV5_IRS_IDR0, &readback);
+		TEST_ASSERT_EQ(readback, i <= pa_range ? val : idr0);
+	}
+
+	kvm_device_attr_set(gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
+			    GICV5_IRS_IDR0, &idr0);
+}
+
 static void test_vgic_v5_irs_regs_attrs(void)
 {
 	struct kvm_vcpu *vcpu;
@@ -1190,6 +1227,8 @@ static void test_vgic_v5_irs_regs_attrs(void)
 				    GICV5_IRS_IDR0, NULL);
 	TEST_ASSERT(ret && errno == EFAULT, "GICv5 IRS_REGS set with bad pointer");
 
+	test_vgic_v5_irs_pa_range(v.gic_fd);
+
 	/* ID restore validation rejects unsupported values. */
 	ret = __kvm_device_attr_get(v.gic_fd, KVM_DEV_ARM_VGIC_GRP_IRS_REGS,
 				    GICV5_IRS_IDR0, &val);
diff --git a/tools/testing/selftests/kvm/include/arm64/gic_v5.h b/tools/testing/selftests/kvm/include/arm64/gic_v5.h
index 2d455515563e0..7f59b4da3aeb2 100644
--- a/tools/testing/selftests/kvm/include/arm64/gic_v5.h
+++ b/tools/testing/selftests/kvm/include/arm64/gic_v5.h
@@ -75,6 +75,7 @@
 #define GICV5_IRS_SWERR_SYNDROMER1	0x03d0
 
 #define GICV5_IRS_IDR0_SETLPI		BIT(9)
+#define GICV5_IRS_IDR0_PA_RANGE		GENMASK(5, 2)
 #define GICV5_IRS_IDR0_INT_DOM		GENMASK(1, 0)
 #define GICV5_IRS_IDR0_INT_DOM_SECURE		0b00
 

-- 
2.34.1

