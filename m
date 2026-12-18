Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608271;
	b=GJkm3Kux//kOiD5y26d3VWxzL4sT864N4YuITKwhn2Gx0cF1DeLWP2lvZ9gUnKrC/fkl
	 bErowMSQ8RCK+vjW2z+VaEExHm9Fep3SJn8sB7RF+p2JOAUaCX5XIJZFssAZiTvFVgsZ4
	 bYyAedRSUBMocXRz2NIbvQkxXBndVACpUr711urTAoDntm7qhSXYZU2d+WglHe9Q3TB+n
	 OkgoJgsqE/Kc8fBNlka1VU62XBbz8RMy/h46uoa1O+oqetV53ukdKanc1/pMz+BpXYm+t
	 4hWn8/Z6CGhTrNaQHVZ9o0KlNPUxZJuNrXH8MxFj6A8OoiCHoJYJArNt5nmSgsJxWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608271;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yvKxCSGr4i4MLBkAz+tIwRuSbsnsSf+dKd9qVobIZPI=;
	b=4W31MsMEJ05J7juvv5bPJ25OLHf1B0Up8PCr3Orakt39XQsSIxX5VUHuH0PapEb8mRDq
	 PVB4Q6Ltg6ikbc+FTpsz+wh22mnuq4nGK1ZTvo0cMxt4e5wKErepPUSUjZMUg9BbVCaJ1
	 WbEQgOow2bgp0vBlA/ErQNSs7cRgFQCkXyKzaOicu+IMH1im5A/IHp+ANi8SztmNAZK/0
	 tOJ6IyISsgFt8T/Z9u71iXCxqremUdPfxTY1ieIiHR9xLf4RZP2/Gy+21AJj9szkhXJVf
	 39Rdz1HQxUQM0OkyItlw7j63SVPjgB7Q6tDKkvDuHqXGOCX5N8CTxPwtk2XMWTOkPlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ro4Z5lxo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8294A606A33B
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 15:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8294A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ro4Z5lxo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4D7631476;
	Fri, 18 Dec 2026 07:37:47 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6C8543F86F;
	Fri, 18 Dec 2026 07:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797608270; bh=wjyPGnZmcdVTNqm7HCgDmgMiPbli9cHwyRxIK2JlfBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ro4Z5lxoybELxkcuFljk6vuYiVg3aYQm0o2t4VhKB+86Iqx6ReW8yoHY4K1xLn8Lh
	 rnQcIxjgGFwADVjlb4UkTIubPwwZDPa8zC7X76B//p0fyU+Z1lv49mSGPFu7wvqewt
	 b1tyzZ34/ltW7FT4C3wcsFRaNfFGoo6KVMdolmJY=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Fri, 18 Dec 2026 15:37:00 +0000
Subject: [PATCH v2 10/10] KVM: selftests: Check irqfd resampling capability
 on VGICv5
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
Message-Id: <20261218-kvm-vgicv5-fixes-v2-10-99358ca7fa6b@arm.com>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
In-Reply-To: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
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
and the ordinary irqfd capability as controls.

Initialise the VGICv5 before testing assignment, which requires an
initialised interrupt controller. Check that a resampling assignment
with two valid eventfds fails with EINVAL, then assign and deassign
a plain irqfd on the same GSI.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 tools/testing/selftests/kvm/arm64/vgic_v5.c | 36 +++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_v5.c b/tools/testing/selftests/kvm/arm64/vgic_v5.c
index 46af291b231c5..d9ed84e096106 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_v5.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_v5.c
@@ -2071,11 +2071,47 @@ static void test_vgic_v3_its_with_vgic_v5(void)
 	kvm_vm_free(vm);
 }
 
+static void test_vgic_v5_irqfd_resample_cap(void)
+{
+	struct kvm_vm *vm = __vm_create(VM_SHAPE_DEFAULT, 1, 0);
+	struct kvm_irqfd irqfd = { .flags = KVM_IRQFD_FLAG_RESAMPLE };
+	int gic_fd, ret;
+
+	TEST_ASSERT_EQ(vm_check_cap(vm, KVM_CAP_IRQFD_RESAMPLE), 1);
+	gic_fd = kvm_create_device(vm, KVM_DEV_TYPE_ARM_VGIC_V5);
+
+	/* Check the capability before initializing the VGICv5. */
+	TEST_ASSERT_EQ(vm_check_cap(vm, KVM_CAP_IRQFD_RESAMPLE), 0);
+	TEST_ASSERT_EQ(kvm_check_cap(KVM_CAP_IRQFD_RESAMPLE), 1);
+	TEST_ASSERT_EQ(vm_check_cap(vm, KVM_CAP_IRQFD), 1);
+
+	vm_vcpu_add(vm, 0, NULL);
+	kvm_device_attr_set(gic_fd, KVM_DEV_ARM_VGIC_GRP_CTRL,
+			    KVM_DEV_ARM_VGIC_CTRL_INIT, NULL);
+
+	irqfd.fd = kvm_new_eventfd();
+	irqfd.resamplefd = kvm_new_eventfd();
+	ret = __vm_ioctl(vm, KVM_IRQFD, &irqfd);
+	TEST_ASSERT(ret == -1 && errno == EINVAL,
+		    "Expected KVM_IRQFD with resampling to fail with EINVAL, got ret = %d, errno = %d",
+		    ret, errno);
+	close(irqfd.resamplefd);
+
+	kvm_irqfd(vm, 0, irqfd.fd, 0);
+	kvm_irqfd(vm, 0, irqfd.fd, KVM_IRQFD_FLAG_DEASSIGN);
+	close(irqfd.fd);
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

