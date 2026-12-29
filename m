Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548891;
	b=fsHpyTUD8iUVuILmZpoutD0izlWqYUyk0GLhhVTM7EKi8jLC2qdg5LlCA3iqQRXtVPFE
	 l3eMbpE+byfkVv+0Z5EIeCgb14VktT1vI2KxGjvXtxa+G1hw+hgmZrLHXtXhL/qlg2I/U
	 k2OJxQzUmmXVaEVllOe2DZpoyv/PtvTYFTG1XjLUl88x0xrnqfglTcRVbDvTrMDMehSxf
	 cM1bpPSjtFEFAawzxDj7ZdukLyJYg2pq+M+aQnaQAnR1XhZEQxugvuDfRLXa6NKIIsPwc
	 8VNeOPkqS2e8mCM+0Wts7LKyghHzmz5XxkQNbHI+tHlznek6joHme2fh07Ubw1U4sVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QeD4O+fRxAOQdZVzuxcHNAS8Iyxhec+9+0AUH5F2JQI=;
	b=Tp/mICXWBRBV/c3GQHLzB56k7gNTyCmGphELkcovzVvrbuyjKtED+WhW4WliRBfxThgU
	 TCZRdkmoWC+hQa8/IsljbkFp8EiT9U23vqlQiGnLgQx0mKg9kDaTkWT4vxcsX8nUhJFXK
	 AdH3kqqWRWY9cS6pMoTZrNjr/KWNU/2b+zyzsyCwD5RXa+8RNhtd6k5BOuuOpvJddLIc0
	 xIYcilr3SmreKgcgrFiCoqy8DVT2raxolSGi8R8kLxOOTNYNoY+r6JueKGaqnaok++U/O
	 vHyiyUhrXOwf4vBivB2CqYaA3YqMK+zzEcIQqUyiSCtPrKkr0xDwZ4ClFru3yFDlFcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYf0M2BM;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BBE606A695
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 12:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BBE606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYf0M2BM
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4f16c88a4c1so1030886f8f.2
        for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 04:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798548890; x=1799153690; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QeD4O+fRxAOQdZVzuxcHNAS8Iyxhec+9+0AUH5F2JQI=;
        b=HYf0M2BMH8vLeVjSt6yMbzeVLwJXYCpgRkg4f+ll3c1Zo+6F3Ad9n3UuXWxp/Eh3zu
         PVropom0N8ybQcJ+wBWdN1w5XN58rc5QzcJ80YgbfWBJS03Lx+jNA23nY8ySDIV1y/qN
         lzd9y64Jw5hSZh5Py/N/JDAtlPBtzzJxtgkNR08IoJMfl0P1awy2Oy006SyYI0srrRQA
         g+UDTI1LytdPoLJuIXz+zoHPFGdZ8VRfBKKrOm3a2tJMD/RS+SdBN0xiFpH4z5n16FNs
         3+zAiOxERHgXQL/u44z2l+bsL4MhwGe/7pZP6BHqto+3WTksd05LkOTmM7Xq0P3AHwuw
         Ndkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548890; x=1799153690;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeD4O+fRxAOQdZVzuxcHNAS8Iyxhec+9+0AUH5F2JQI=;
        b=TNBSaDlCOaE5tbzIz/SIAdf+CT0Dwar0GbODDDgkUmYE2UmdGtm70ievm+gm+d5Pn6
         JuhO6AGFjZXuQvF5r3dQYAanlytbgVNkFJynlO2Zn0kpuvF14D71oYMhUGeRvBMTz2GH
         tp39W3KbDwzDY8jhFMrtv8miOTL001/sqZ/bzSHmuRRT1V43Wzn4wCCSbmSe6qb4dYnr
         jQBJWP3hB8tv6db3xwuVU18wdVshDNvrjxysoLFRcOiEtq6DfVjYUrQrRKHWCp4/JkLB
         ejEV1ors3MalMZi3e/77/f5BghLwsvkGST6pJjVkSh9z5kcgMgmKLGqMqjWv+lEs4UOX
         BPYQ==
X-Forwarded-Encrypted: i=1; AL+hErEgYyl9pLM3rP+O+MvHZdSgS1pMfl1l2bYB5SCwF1C4BBWbyQdaALRX5JhVumCxT23niCrqDVc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHiAGgbNUTJZ2zahJs9mYpK0Cxisca6Jt/I66FGrzinAzvYlobS
	RWDpqZisn29Bg1jzIWfIYh8h4ET9doxpiR5dMa8ZMHHb7q1byKZZVg8WR6SEEx8BJUAHSpb4udL
	lZrhDqvLjmOZrCw==
X-Received: from wrpt10.prod.google.com ([2002:adf:f60a:0:b0:4ea:aa1a:37ee])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:25ca:b0:4f1:5493:5cc5 with SMTP id ffacd0b85a97d-4f15493601emr21007543f8f.46.1798548889475;
 Tue, 29 Dec 2026 04:54:49 -0800 (PST)
Date: Tue, 29 Dec 2026 12:54:17 +0000
In-Reply-To: <20261229125417.3639792-1-smostafa@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261229125417.3639792-1-smostafa@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229125417.3639792-3-smostafa@google.com>
Subject: [PATCH 2/2] KVM: arm64: selftests: Test irqfd resampling in vgic_irq
From: Mostafa Saleh <smostafa@google.com>
To: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	suzuki.poulose@arm.com, seanjc@google.com, pbonzini@redhat.com, 
	shuah@kernel.org, Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a test that injects a level-triggered SPI through an irqfd with a
resamplefd, acks and EOIs it without forcing an exit in between, and
checks for exactly one resample notification. It fails without the
previous patch.

The existing level-sensitive tests cannot catch this: they lower the
line with a ucall before the EOI, so KVM sees the SPI active, and their
irqfds have no resamplefd.

Only run the test without split EOI, as a DIR write can trap while the
SPI is active. Also drop the claim that wait_for_and_activate_irq() is
only used by test_inject_preemption().

Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 tools/testing/selftests/kvm/arm64/vgic_irq.c | 65 +++++++++++++++++++-
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_irq.c b/tools/testing/selftests/kvm/arm64/vgic_irq.c
index 3cb85932ee85..cc3169defba4 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_irq.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_irq.c
@@ -29,6 +29,7 @@ struct test_args {
 	bool level_sensitive; /* 1 is level, 0 is edge */
 	int kvm_max_routes; /* output of KVM_CAP_IRQ_ROUTING */
 	bool kvm_supports_irqfd; /* output of KVM_CAP_IRQFD */
+	bool kvm_supports_irqfd_resample; /* output of KVM_CAP_IRQFD_RESAMPLE */
 	u32 shared_data;
 };
 
@@ -58,6 +59,7 @@ typedef enum {
 	KVM_SET_IRQ_LINE_HIGH,
 	KVM_SET_LEVEL_INFO_HIGH,
 	KVM_INJECT_IRQFD,
+	KVM_INJECT_IRQFD_RESAMPLE,
 	KVM_WRITE_ISPENDR,
 	KVM_WRITE_ISACTIVER,
 } kvm_inject_cmd;
@@ -339,8 +341,7 @@ static void guest_restore_active(struct test_args *args,
 /*
  * Polls the IAR until it's not a spurious interrupt.
  *
- * This function should only be used in test_inject_preemption (with IRQs
- * masked).
+ * This function should only be used with IRQs masked.
  */
 static u32 wait_for_and_activate_irq(void)
 {
@@ -488,6 +489,22 @@ static void test_restore_active(struct test_args *args, struct kvm_inject_desc *
 		guest_restore_active(args, MIN_SPI, 31, f->cmd);
 }
 
+static void guest_irqfd_resample(void)
+{
+	u32 intid;
+
+	local_irq_disable();
+	KVM_INJECT(KVM_INJECT_IRQFD_RESAMPLE, MIN_SPI);
+
+	/* KVM must not see the SPI active, so don't exit before the EOI. */
+	intid = wait_for_and_activate_irq();
+	GUEST_ASSERT_EQ(intid, MIN_SPI);
+	gic_set_eoi(intid);
+	GUEST_SYNC(0);
+
+	GUEST_ASSERT_IAR_EMPTY();
+}
+
 static void guest_code(struct test_args *args)
 {
 	u32 i, nr_irqs = args->nr_irqs;
@@ -507,6 +524,11 @@ static void guest_code(struct test_args *args)
 	reset_priorities(args);
 	gic_set_priority_mask(CPU_PRIO_MASK);
 
+	/* An EOI write alone doesn't deactivate the SPI with split EOI. */
+	if (level_sensitive && !args->eoi_split &&
+	    args->kvm_supports_irqfd_resample)
+		guest_irqfd_resample();
+
 	inject_fns  = level_sensitive ? inject_level_fns
 				      : inject_edge_fns;
 
@@ -663,6 +685,41 @@ static void kvm_routing_and_irqfd_check(struct kvm_vm *vm,
 		kvm_close(fd[f]);
 }
 
+static void test_irqfd_resample(struct kvm_vcpu *vcpu, u32 intid, u32 max_routes)
+{
+	struct kvm_vm *vm = vcpu->vm;
+	struct kvm_irqfd irqfd = {
+		.fd = kvm_new_eventfd(),
+		.gsi = intid - MIN_SPI,
+		.flags = KVM_IRQFD_FLAG_RESAMPLE,
+	};
+	int resamplefd, ret;
+	eventfd_t count;
+	struct ucall uc;
+
+	resamplefd = eventfd(0, EFD_NONBLOCK);
+	TEST_ASSERT(resamplefd >= 0, __KVM_SYSCALL_ERROR("eventfd()", resamplefd));
+	irqfd.resamplefd = resamplefd;
+	kvm_set_gsi_routing_irqchip_check(vm, intid, 1, max_routes, false);
+	vm_ioctl(vm, KVM_IRQFD, &irqfd);
+
+	ret = eventfd_write(irqfd.fd, 1);
+	TEST_ASSERT(!ret, __KVM_SYSCALL_ERROR("eventfd_write()", ret));
+
+	vcpu_run(vcpu);
+	if (get_ucall(vcpu, &uc) == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(uc.cmd, UCALL_SYNC);
+
+	ret = eventfd_read(resamplefd, &count);
+	TEST_ASSERT(!ret, "Missing resample notification for SPI %u", intid);
+	TEST_ASSERT_EQ(count, 1);
+
+	kvm_deassign_irqfd(vm, irqfd.gsi, irqfd.fd);
+	kvm_close(resamplefd);
+	kvm_close(irqfd.fd);
+}
+
 /* handles the valid case: intid=0xffffffff num=1 */
 #define for_each_intid(first, num, tmp, i)					\
 	for ((tmp) = (i) = (first);						\
@@ -714,6 +771,9 @@ static void run_guest_cmd(struct kvm_vcpu *vcpu, int gic_fd,
 					test_args->kvm_max_routes,
 					expect_failure);
 		break;
+	case KVM_INJECT_IRQFD_RESAMPLE:
+		test_irqfd_resample(vcpu, intid, test_args->kvm_max_routes);
+		break;
 	case KVM_WRITE_ISPENDR:
 		for (i = intid; i < intid + num; i++)
 			kvm_irq_write_ispendr_check(gic_fd, i, vcpu,
@@ -761,6 +821,7 @@ static void test_vgic(u32 nr_irqs, bool level_sensitive, bool eoi_split)
 		.eoi_split = eoi_split,
 		.kvm_max_routes = kvm_check_cap(KVM_CAP_IRQ_ROUTING),
 		.kvm_supports_irqfd = kvm_check_cap(KVM_CAP_IRQFD),
+		.kvm_supports_irqfd_resample = kvm_check_cap(KVM_CAP_IRQFD_RESAMPLE),
 	};
 
 	print_args(&args);
-- 
2.98.0.rc2.307.g244b56dba8-goog

