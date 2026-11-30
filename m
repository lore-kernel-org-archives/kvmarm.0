Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028528;
	b=uiVQ84Mher+kWTH00sELgV7zTUef6pQgd2luyn/tPrHpWlC0KB+x6C99GDq78mAvY5Dj
	 0ypZAarLDQwj96DxmIegruHkNLStbRnps+b/HYSYSpkhVgT4ZZW0f/6cqvWNJTwWS8SPn
	 blokxnkwOvcNytDVeTx1sZZDMZGIyGsuLuAdG5Yrc2eR8Kpt7kgZ8+REj9GB3xIdkPKF0
	 6UwPCOXjmJftioCsW/WvcTS1DqyqWNW6fSkMxq6k1X4li/AMBC8SeXiZJ2IpYUKmY/OeV
	 6OYILs1oxyx0l6w+VEsfqykaEoyLll1Xw0fxMzAvGTFeiDJRhzW3TgNHFBFJmO38sgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4UYRMeVA/SuddvITEJJcZWTuqpuhtNJOQ9XPzI5C480=;
	b=Gm6u3LVrYkW+uTw0tm5I6v4GWGNVToSeNjSP7pXbyfPYBrfJX1d0Gq+NgyO2cTzU8D9V
	 uVO0KrdgxyqSObdmSOEzNBd5t+06H9tpA0IPp4+W6/b+jyLnnGLLkA725iFmeQhrquBcs
	 YGO+fAg3cZkYt2sypzUrMqywT815VtXF5b+wGxav7jgFPBBjxuzYhzBuMyeuqWbN4J7q6
	 dbS+gqMZmGyAyBV6Pw9av8SQNGuH1gRZ1yQfl41Bm6ahtJxu+pHoEAnmUcjVg+hBhNOt5
	 PbeZ3cGHpD2/56d1BapxsUiDrOONB8YX4XWJ5L62jKYRUPkz4HWyYWnZGGwXt45xe8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ExCNqTvZ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485C2606A336
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 485C2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ExCNqTvZ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so106987485e9.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028527; x=1796633327; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UYRMeVA/SuddvITEJJcZWTuqpuhtNJOQ9XPzI5C480=;
        b=ExCNqTvZWjcSsG3iF+3cF1lkmFVt1dqWBeKUQOb7X5obZORRaA6Pdl1puNXQajXtRm
         6LDVMudsxShfLC8O3f+qiskJMRGmA0gOWfJtd/yGnqbyT5sCGalo++T7ljkTaERQd6N+
         3KwHkT+KQpRh814Y9UV6G1+gRj/RLpLeF9bNgTOSoRrNRqhq3J1Oixm7vYNVrL+fVRmt
         7maSn0Va9yAZqsEXlXThviPFWh3EGE1CuGF5YzXdJf+3jQECawoztqUnqxOdY4qR93dq
         /o+OiUssN8xa4mGUkVoUQSv2e08IPArAz8Ou56QkzNLPcziEbScejeKMJm84GfclAlwW
         K5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028527; x=1796633327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UYRMeVA/SuddvITEJJcZWTuqpuhtNJOQ9XPzI5C480=;
        b=vgGfnBd2SGD3KUnMDe2frZHz9Yn2Xtb0wuDIp+E+4spq31uMnfM50KPJ5L7FPWuxkJ
         h/7LNBN2JMqGPP7QyTg8k4JxQoCmXWSPV7oOxB7JO3WsnKmNlzVWMAWHRINoA3iSiMFG
         9ethU0WtW6lJBtS2xjq3tJpggDFKi/ZhSaHhtKr77YYE3nUZdjLzpdCI7ZMi/XlO4a0K
         0N5sm2QKfg4EHkhhisMQ9An/p7PIjUUYolKPWZJyzN3ZYoXkYf/PwQf/vCBDQAhZ0yoz
         OWTNEWwb8e/jtBtxUwARgQjTCI/KQtwkyoOReLKsNI/vqkyMH03/wjRRf1Se7A6xZIVO
         bEPA==
X-Forwarded-Encrypted: i=1; AL+hErH8pau6WHUay0zUAL851q2wR5x8yWa7iXKJTJWc+UuzmKM+KIjEZXPDxxoRpjJawUe/BtTgAOA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/tUC8mlWuDqNA9r0GicnyuMLd0Eu4alM4w2wC0xSQ2fBPolcQB
	vFCm981Fx21ocVDuyMqFtw2yaDESHpuYCPYRaH9G5iw9jisXX4Vz4jE2iUNbpBjJ0Po=
X-Gm-Gg: AZFdTZcjzjXhBWzBHqHgfaA7LT73QMQu30X+3LSAXhV+Qx1NGCCzxjmPa4+OJappQ+6
	XkKzOZGxT/lxJ34TbLP1uhls1fen0ojjmahky6klSLd5vykIsyyCprKhKxZ3smFLYe9/WTBGrPt
	jlRTXtQ8art9TM37L2uRp7w6Ss9C5RiHn3JsJswuVDYnR3VgSxL9Twv2NST40wW0gykZCAc7sK7
	KyePkgWngNNM/IYhR5rfSUvYCVQTD0Yyn4PkDAToZg4QXuWwkYw084ReHVcz7dnW6yqvLiiFsjO
	623JFbFNrEXuciNm/LJyMdk+KXgnjMuAn4XMjVg0leSgMnOfqaOLW0Wm1cAKxiuwtdC9lQdW0kJ
	2B4/FSr34skugKPVjmBe6crB6YpbY3wlrGN9V+H49E8Y9kMBDCHx3NurC+XNzKu32Zyt3Wt51VG
	Sej4fE4+9d9DDx30Hb4Kh+CKJ8pNtowDZAx2nDpfBKc+3Wk//vdKS1UJ+VbstjfQKmT7fRPFuSW
	8rUkuea+GxhAEz/eRh48dbxtYZuoYtQXnqnPG1QPAXJJrERrm2ZIOIC3ny4aWBhoY63uBZ/kIQ+
	WMFWed092BF9tcvrAOM=
X-Received: by 2002:a05:600c:674b:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bb8880f25cmr611914195e9.11.1796028526733;
        Mon, 30 Nov 2026 00:48:46 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc9f80c59sm1886015e9.1.2026.11.30.00.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:46 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:20 +0300
Subject: [PATCH v3 8/9] KVM: arm64: nv: Re-inject a stored SError after the
 exit is handled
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
Message-Id: <20261130-double_exception_v3-v3-8-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0

KVM only has room for one pending exception or PC increment per vcpu.
If something is already pending and we try to add another through
kvm_pend_exception() or kvm_incr_pc(), it triggers a WARN().  If we add
an exception on top of an exception, the first one is lost.  If we add a
PC increment on top of an exception, the PC increment is lost and the
trapped instruction runs again.

Normally an exit handler records an exception or a PC increment, and
__kvm_adjust_pc() commits it before the next guest entry.  However, with
nested virtualization kvm_nested_sync_hwstate() can add an exception
before the exit handler runs.  It re-injects a stored SError after the
guest exits but before handle_exit(), which can pend the SError as an
exception.  The exit handler then records its own on top, for example an
HVC forwarded to the guest hypervisor, the FPAC for a failed ERETAA, or
the PC increment for a trapped instruction it has emulated.  This
triggers the WARN().

In this situation where we have two exceptions, the correct order is to
handle the exit first and then the SError.  Change the
kvm_nested_sync_hwstate() function to only store the SError.  Then
kvm_nested_flush_hwstate() uses __kvm_adjust_pc() to commit the exit
handler's exception or PC increment, re-injects the SError, and the
guest is entered.  The early re-injection was there so that a pending
SError wakes the vcpu from WFI, so kvm_arch_vcpu_runnable() now treats
a deliverable stored SError as a wakeup.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Fixes: ce66109cec86 ("KVM: arm64: nv: Take "masked" aborts to EL2 when HCRX_EL2.TMEA is set")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: No change
v2: No change
---
 arch/arm64/include/asm/kvm_emulate.h |  1 +
 arch/arm64/kvm/arm.c                 |  1 +
 arch/arm64/kvm/inject_fault.c        |  6 ++++++
 arch/arm64/kvm/nested.c              | 16 ++++++----------
 4 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index a40f434b64f0..3ef257b3c2a3 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -48,6 +48,7 @@ void kvm_skip_instr32(struct kvm_vcpu *vcpu);
 void kvm_inject_undefined(struct kvm_vcpu *vcpu);
 void kvm_inject_sync(struct kvm_vcpu *vcpu, u64 esr);
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr);
+bool kvm_nested_serror_deliverable(struct kvm_vcpu *vcpu);
 int kvm_inject_sea(struct kvm_vcpu *vcpu, bool iabt, u64 addr);
 int kvm_inject_dabt_excl_atomic(struct kvm_vcpu *vcpu, u64 addr);
 void kvm_inject_size_fault(struct kvm_vcpu *vcpu);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index fe5e4e47b935..8923d28185c7 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -966,6 +966,7 @@ int kvm_arch_vcpu_runnable(struct kvm_vcpu *v)
 {
 	bool irq_lines = *vcpu_hcr(v) & (HCR_EL2_VI | HCR_EL2_VF | HCR_EL2_VSE);
 
+	irq_lines |= kvm_nested_serror_deliverable(v);
 	irq_lines |= (!irqchip_in_kernel(v->kvm) &&
 		      (kvm_timer_should_notify_user(v) ||
 		       kvm_pmu_should_notify_user(v)));
diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
index 0f6a89b65074..1d5dfd4b9e00 100644
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -357,6 +357,12 @@ static bool kvm_serror_undeliverable_at_el2(struct kvm_vcpu *vcpu)
 	return !(vcpu_el2_tge_is_set(vcpu) || vcpu_el2_amo_is_set(vcpu));
 }
 
+bool kvm_nested_serror_deliverable(struct kvm_vcpu *vcpu)
+{
+	return vcpu_get_flag(vcpu, NESTED_SERROR_PENDING) &&
+	       !(vcpu_is_el2(vcpu) && kvm_serror_undeliverable_at_el2(vcpu));
+}
+
 int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 {
 	lockdep_assert_held(&vcpu->mutex);
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 78d5b18dbd2d..f063c01c565a 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -2213,8 +2213,11 @@ void kvm_nested_flush_hwstate(struct kvm_vcpu *vcpu)
 	if (!vcpu_has_nv(vcpu))
 		return;
 
-	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING)))
+	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING))) {
+		/* Commit the exit handler's exception first */
+		__kvm_adjust_pc(vcpu);
 		kvm_inject_serror_esr(vcpu, vcpu_get_vsesr(vcpu));
+	}
 
 	vgic_v3_nested_update_mi(vcpu);
 
@@ -2231,18 +2234,11 @@ void kvm_nested_sync_hwstate(struct kvm_vcpu *vcpu)
 
 	/*
 	 * We previously decided that an SError was deliverable to the guest.
-	 * Reap the pending state from HCR_EL2 and...
+	 * Reap the pending state from HCR_EL2, and re-inject it from
+	 * kvm_nested_flush_hwstate() once the exit has been handled.
 	 */
 	if (unlikely(__test_and_clear_bit(__ffs(HCR_EL2_VSE), hcr)))
 		vcpu_set_flag(vcpu, NESTED_SERROR_PENDING);
-
-	/*
-	 * Re-attempt SError injection in case the deliverability has changed,
-	 * which is necessary to faithfully emulate WFI the case of a pending
-	 * SError being a wakeup condition.
-	 */
-	if (unlikely(vcpu_test_and_clear_flag(vcpu, NESTED_SERROR_PENDING)))
-		kvm_inject_serror_esr(vcpu, vcpu_get_vsesr(vcpu));
 }
 
 /*

-- 
2.53.0

