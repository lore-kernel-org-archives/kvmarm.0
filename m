Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507567;
	b=knY4JPqjfnMYm8E8YfVBQZCtYxXT7rcuMCOjI3Gn7p7g3dX26VXKQBEmUdRKj/X3Ymp0
	 oPr6IByVVOnEHl+Ubs/z48EqaZVUNTvlFbTbRMJIIA5AHjdL3bQXvyHMT4zLQNfBfOTN5
	 5qubyoDPAGJ0TL+PNhtU/syoNOUuRjLjrq9uHnerB2FjI7l3WQRdtn4ODfc+9TpMfxLEy
	 265ksoRm6mHEZwQZhsKsqHim9sIiA0HzTWHUMIbE7dtytXRQV41P8F4rQRfbOg3bIb4XC
	 B4PJ80Emq1u1lVNa9rXTXHS16XNUOdF7glW4sS2TP6ig34o29KiLTAe1rDJW6K+LlcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507567;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=CSHbdk3opg4guaqJ13b+nbOR2MJlsob7EUwT2i0Q8kI=;
	b=CF89QD4e4wvDozIETTvW+GPs5Ou+ch9Qzdsxn2s686Pkv/xfqYiwKP0+n0PonpiZINIM
	 iT9lDR1LnnMmsnKtsVrHnACho3d8YNWUliQhRAVWoxZLLGaGcmxVOgvqww8iPbJbeFM5k
	 +vuN7fCfWqykuOqsJuZ1lK7d4VOkeSGV4gPkqAVYs5uVvaNQSVHAJZXGpM2ZsQ9nj0+WD
	 dYxkCMJcK6PgotEM7M9W6BDr1mq6GMVxJQIPiVqEwhiXklEUgnnFKX9u1HISvKixb9hnc
	 BnWAkYZm7aoqmupPz5C5TCFUu1pm1hHb45nW7wcuFSAPfGpGJhO8KU2++7efn+fkNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lfp24sXA;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D2BB606A332
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 11:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D2BB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lfp24sXA
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 30C0619F6;
	Thu, 17 Dec 2026 03:39:24 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 807E43F871;
	Thu, 17 Dec 2026 03:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507566; bh=YpPoBuSQWkxjRmnXOdKmreGv6vV3gbSfJuQt0mGQVwg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lfp24sXAvXy0vC5E7wacxGMKlwIZM2VZdMrN9EzgUvWkX6bMEplEm3D6s/eaX0RNk
	 rDG11r47l+H8LQt5pGsoGBI3D74NmmPlgLtb5D4GVSnfgKwGk2REkJHUe8ef2dQmVf
	 BDuJ64v9yIxOczniX1JhrEkhbatxyb7n6dzMkjCw=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:37 +0000
Subject: [PATCH 10/10] KVM: selftests: Check irqfd resampling capability on
 VGICv5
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
Message-Id: <20261217-kvm-vgicv5-fixes-v1-10-4e187e919e8f@arm.com>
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

Userspace can use the VM's KVM_CAP_IRQFD_RESAMPLE result as soon
as it creates a VGICv5. If KVM only changes the result during VGIC
initialisation, userspace can still select a resampling path that
won't work for that VM.

Query the VM before and immediately after KVM_CREATE_DEVICE to
check that support disappears at creation. Check the system query
and the ordinary irqfd capability as controls. Initialise the
VGICv5 before assigning and deassigning a plain irqfd, since
assignment requires an initialised interrupt controller.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 tools/testing/selftests/kvm/arm64/vgic_v5.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_v5.c b/tools/testing/selftests/kvm/arm64/vgic_v5.c
index 46af291b231c5..0e40b4661fb29 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_v5.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_v5.c
@@ -2071,11 +2071,39 @@ static void test_vgic_v3_its_with_vgic_v5(void)
 	kvm_vm_free(vm);
 }
 
+static void test_vgic_v5_irqfd_resample_cap(void)
+{
+	struct kvm_vm *vm = __vm_create(VM_SHAPE_DEFAULT, 1, 0);
+	int gic_fd, eventfd;
+
+	TEST_ASSERT_EQ(vm_check_cap(vm, KVM_CAP_IRQFD_RESAMPLE), 1);
+	gic_fd = kvm_create_device(vm, KVM_DEV_TYPE_ARM_VGIC_V5);
+
+	/* The capability changes as soon as userspace creates a VGICv5. */
+	TEST_ASSERT_EQ(vm_check_cap(vm, KVM_CAP_IRQFD_RESAMPLE), 0);
+	TEST_ASSERT_EQ(kvm_check_cap(KVM_CAP_IRQFD_RESAMPLE), 1);
+	TEST_ASSERT_EQ(vm_check_cap(vm, KVM_CAP_IRQFD), 1);
+
+	vm_vcpu_add(vm, 0, NULL);
+	kvm_device_attr_set(gic_fd, KVM_DEV_ARM_VGIC_GRP_CTRL,
+			    KVM_DEV_ARM_VGIC_CTRL_INIT, NULL);
+
+	eventfd = kvm_new_eventfd();
+	kvm_irqfd(vm, 0, eventfd, 0);
+	kvm_irqfd(vm, 0, eventfd, KVM_IRQFD_FLAG_DEASSIGN);
+	close(eventfd);
+	close(gic_fd);
+	kvm_vm_free(vm);
+}
+
 void run_tests(u32 gic_dev_type)
 {
 	pr_info("Test VGICv5 and GICv3 ITS model mismatch\n");
 	test_vgic_v3_its_with_vgic_v5();
 
+	pr_info("Test VGICv5 irqfd resampling capability\n");
+	test_vgic_v5_irqfd_resample_cap();
+
 	pr_info("Test VGICv5 address attrs\n");
 	test_vgic_v5_addr_attrs();
 

-- 
2.34.1

