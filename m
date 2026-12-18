Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605701;
	b=zlRueTyAC2u7bkbREG8CNB26gDs9LDYYivDo+AzCt6ES+Ttye3NicJMuGTsy6ZiJt6kJ
	 aXSkbyKkz9MLXXpAaf8mQkXHtPOTSNuAAgOmOT05jX6fqk9YlvcJcV0Zxg86kEH8FPufz
	 A+QsRb/PFe9gEJy+SXjxnWVVf6Pq22jBlasgbgBhFszdKmKaqbPF6aGrmbTyZGWgu4ZPS
	 c6aGSfB67/v8NQEwe7S2HmCImMMaETTbjI+pJOhd1GVRMeQjXsFW5xH0/kAuWDBc4w3+P
	 MFPUvnFGM4abxmeXky8Tkcb0Npp6Ox6ISj/PV2bgQ/nB0x8IG6CtqL5GncVHQXS/W8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605701;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=e/690bgeIoGdWQRqNX+tRYu4E3wlp/ERRnKW8e7HYLU=;
	b=auOHzjdoKtAJRjZICRnHaQDD9o6zvtXZuK/MH0fw/EDyticbhF2dlr37jHXUqLMiOPDX
	 afUE+5IQEUY9vVU5ojIEVUE2vgXwAGH29hKeoNQPeyVyurlH2QF6slS/z7xXwPTWwOo8+
	 8m/vx2Iv2nTKcsEkaVHWtAaazKnqCnMPB1Xysv5BJ1u6Hrl2d56vFMnhnZ6tiokCYeJHv
	 UeUgDAv6UPBp5frgdC4dvQ9XvqzdZr6AfijJafMqdkWO2/vZMqOeEsdUvXHvE8oIvHMqy
	 QQzMAgNbitOb74GGxC4b2tsdVd2eblVkU87MqBlzRYolxoY4rGaNHYRXJr7cm3gL6dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFALtgOX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F90606A33B;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFALtgOX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84691F00AEA;
	Fri, 18 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605701;
	bh=e/690bgeIoGdWQRqNX+tRYu4E3wlp/ERRnKW8e7HYLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NFALtgOXJikrPBtA3Ukx6syO7IEnz0Dc5uGK5z6/cbZ4WNkJ9KzjhEVJRbLEAJ8F4
	 lWlmF5SQxstcmVz+vFnzgv2Dbn9judU+79BIpJEDC8DlaxFXBxIx8SwaAkBPpJAunC
	 or5JJnmxxurPIQaS35iMwdRegm9i0wz/7R+aX9tdhDPyxwyYZSIIzdVHsl0T2qNxMd
	 h04MzEGwQhzLlXkf/Q9rRFhv18ccN/uFs74RmQ4Tu5r1ecka6TcT0FN6MCglGxBwA9
	 dR7qm6S/IVcYMJ5hnlIlMAeEFinrlZq9ibi1dK94IU+DSGBa1iujs/n5G6B9Y7zIZm
	 GVbhlswFIlvwg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMJ-0000000DBAg-0jna;
	Fri, 18 Dec 2026 14:54:59 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Jia He <justin.he@arm.com>
Subject: [PATCH 6/8] KVM: arm64: Use KVM_REQ_UNBLOCK as WFI exit method
Date: Fri, 18 Dec 2026 14:54:52 +0000
Message-ID: <20261218145455.3631025-7-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218145455.3631025-1-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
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
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, sascha.bischoff@arm.com, justin.he@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

From: Sascha Bischoff <sascha.bischoff@arm.com>

The common halt loop consumes KVM_REQ_UNBLOCK when a vCPU is blocked.
The request can also arrive after a vCPU has left the halt loop, or
while it is running. In those cases arm64 leaves the request pending,
so each pass through the run loop finds work that it cannot clear.

Consume KVM_REQ_UNBLOCK in the normal arm64 request path as well. The
halt loop still consumes it when the vCPU is blocked, while a running
vCPU can now make progress after receiving the request.

This can be further used to guarantee that we wake-up from WFI when
is it necessary to reload the state after enabling the vgic.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/arm.c       |  3 +++
 arch/arm64/kvm/vgic/vgic.c | 23 +++++++++++++++++++++++
 arch/arm64/kvm/vgic/vgic.h |  1 +
 3 files changed, 27 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index ad3a22eee2046..b33e9ef0e862a 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1264,6 +1264,9 @@ static int check_vcpu_requests(struct kvm_vcpu *vcpu)
 		if (kvm_test_request(KVM_REQ_VM_DEAD, vcpu))
 			return -EIO;
 
+		/* The halt path consumes this when blocked. Clear it otherwise. */
+		kvm_check_request(KVM_REQ_UNBLOCK, vcpu);
+
 		if (kvm_check_request(KVM_REQ_SLEEP, vcpu))
 			kvm_vcpu_sleep(vcpu);
 
diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
index 39042f0878791..a234bb2fc3f23 100644
--- a/arch/arm64/kvm/vgic/vgic.c
+++ b/arch/arm64/kvm/vgic/vgic.c
@@ -1274,6 +1274,29 @@ void __vgic_put(struct kvm_vcpu *vcpu, bool entering_wfi)
 	}
 }
 
+void __vgic_reload(struct kvm *kvm)
+{
+	const struct vgic_dist *vgic = &kvm->arch.vgic;
+	unsigned int request = KVM_REQ_RELOAD_GIC;
+
+	/*
+	 * On enable, queue reload without a kick, then broadcast UNBLOCK
+	 * once so WFI'd vCPUs leave the halt loop before reloading.  On
+	 * disable, reload alone is sufficient.
+	 */
+	if (vgic->enabled) {
+		struct kvm_vcpu *vcpu;
+		unsigned long i;
+
+		kvm_for_each_vcpu(i, vcpu, kvm)
+			kvm_make_request(KVM_REQ_RELOAD_GIC, vcpu);
+
+		request = KVM_REQ_UNBLOCK;
+	}
+
+	kvm_make_all_cpus_request(kvm, request);
+}
+
 int kvm_vgic_vcpu_pending_irq(struct kvm_vcpu *vcpu)
 {
 	struct vgic_cpu *vgic_cpu = &vcpu->arch.vgic_cpu;
diff --git a/arch/arm64/kvm/vgic/vgic.h b/arch/arm64/kvm/vgic/vgic.h
index 4668c2aaafb63..093a51ea50b25 100644
--- a/arch/arm64/kvm/vgic/vgic.h
+++ b/arch/arm64/kvm/vgic/vgic.h
@@ -539,6 +539,7 @@ void vgic_its_debug_destroy(struct kvm_device *dev);
 
 void __vgic_load(struct kvm_vcpu *vcpu, bool exiting_wfi);
 void __vgic_put(struct kvm_vcpu *vcpu, bool entering_wfi);
+void __vgic_reload(struct kvm *kvm);
 
 #define kvm_vgic_load(v)	__vgic_load(v, false);
 #define kvm_vgic_put(v)		__vgic_put(v, false);
-- 
2.47.3

