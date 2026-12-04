Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374115;
	b=Rq2f09SqG0ngk9hG96JJZ3CeQmL7nCt/a+nRb4ImsIPQI8aqCI/zNLbQM3XTPfvToT2p
	 xE3XRqPZ0JsP2DM1ahy9wLjdCBHyfG1TGfz/+qs8Vgz+uELyhb+BkcRXEpyrbkH6P8WdV
	 AWpOaobMahNx7Ws+f5mqigKgX1QWKZDbBsDl7nLhK9T2UdfKMJ2VbPI2OB4p1+qJQAoag
	 sD+qN9fnySbDKD3OynBnKvzaz2WpiBWb91ARoLACybqjc7OrG9Lh4HQLa2KnmqBWOzg8+
	 zzoP2BqVMD3W88ShyNQuqckRT6zkJbJSzXZ5qwZQ9MSsfllEhPxW3EDYz47eGSDVU0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
	b=voLSbUKeeDWAawMSZ5nGA207zDfq2md2xC9N2OUK2ubgOnng0R3/Hcsbt5kZ+WtDW9Bh
	 dOX/+dB03PN1+dYxMrDXEj7KzNdbtYMrU1/6WP3OlgXMPdfUfy2+8UfBIj3LvRETlABsr
	 iE+zbXXtiPyHOLaBLJ8a+oJozOofgdsrNnpnY7uxUiF0UfJRs/MiqkU63JxQdmEh2pJWL
	 XDF1LrqGqyUpsXQJBdkJv8jBmFFp+NR0Xy3b1vJsv1+5wh6KBZeqqReKJNaf3WdLdRlOI
	 Z1KRgHUG30xg10sMyTCzfCv1kZuGP2QLyPDelwNr1bRjsAvewm5F9WSr3PdltABo2DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RiJ6L6vu;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73AA606A6A1
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 08:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73AA606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RiJ6L6vu
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso4878235e9.1
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 00:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374112; x=1796978912; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
        b=RiJ6L6vuswSgXm3lsCft2eUo8/SPZDw1Ord6+z6+QSz1dONUDiJsOnAZZzogrZhCQ1
         Dwpbln6gfDImeRt5QH44loJ/A6HMxzBDADN7KJ9XMZMHtfJP3bREOVl5nTusWMLAsKBk
         2F+RYykuzLlBaB4IZlR88wAHZXfIY7UlU/01fgBj3TrmAE8yC84/hS/yrsWwNrQ3VNor
         KufdndMIVOhDuEj4C7vFjd59vdTDnevhz6xsth01F+K/SKuOKmoVGpR4d6s2bcOYprS5
         BRkrZRtd9rArokjbxWBRvVay4uulJF02dd/+srciIgsxkoQtUSAgwm8t6E153mmxIhaK
         AStg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374112; x=1796978912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
        b=FpMSSRsNa1iBf8ArQhddu1AiYDbM4z20sOn4BpdQJS/2D1y2LXvycCWzRP44Pktm53
         qcC8E4kHhpKwBGvkfT5ZOPLeRYsuXpuYnTpE0UKYr03TL+vEJUl9QkaT/LPnINEEW+8s
         oskjCWEUobMJPPw6pRNMg2FTkurK6tyvd799Okn8exxAYHhZuI0+v2bzviiidzYBvBO1
         zEbTH9qbCNmFpx2IVYjMo1f2fpmXydVXXrqSkzzZlrmVoAla/TVlTCKQi8+WCt2i6zGj
         8mrk9ipz7QNyiB7IVqobIt1Z0lZ7H/5Zzfm+gjuVmeREU9Qh+yqxn/UtiLjyiZUoE50s
         m6aw==
X-Forwarded-Encrypted: i=1; AL+hErG8vH3DskqE+m6HZ/q5XLe608u5aTKobiYLiiVxHqdP44xaa4yUKjA34XQke8IzQdcci5v8AHQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9RNz+5jZ+qAP8xZpk7hkF4WwZD7wYajmpYkILGJYzFMAU5j/LE
	us4+eJPEspJ2fpe9B827V0DgI8mPjbLP4TtTUePCOnjtYpU3sm/CWWeAZRwZHHx7Dao=
X-Gm-Gg: AZFdTZc+WJObBqDPPnxNIYAj7elq9BEa38M+iCuSnqMmsIG2lCy9S/Y4smdcL7nUMmS
	EbOEMAHKCQZtILTrsdVBjWE4uqtIlajXIvWEWzRxOE4bjzxlUZwuPC/vXYLshZqBhDMF0IkrIcd
	Q7x1xQQx12E4ZXd6bdHzzzlRoDgMAvfkGVRSaXVKxj+Fz0FTD18T5/L5hKxD93+FH4yrn5dVksO
	5e9UEc/vZ8E1J5woyqDBT/lMmoIZa71vFSGA9DK5w3sfNa5pt+fc7asX5TlNPjnNtrfP0qxuXPV
	kCwTk5IvRVRTRKmYjrUxuVr64PepR3lx2g9IT6XcjfOdx0nz6JkquEUzNA+frdIQwSx8JzFa0d4
	p1H6kv970d8Nb3zuX4+6p8LdT2OoZNqxp1ZxXiYBGJkREbmFoHEjemSsttAZk1Q2Zmn20HYxcIB
	twXWa3VdIKt34YRND7VQ8GNpsubWNHSa9RARcXvppgUTqbYcgA8fUCGtlz1qFayrgUW30q9iVLn
	bKjSyyJ0fr5Moue+xWmg5Hkdb6eDrnrH1svdo1jZGpr83K0Yrksi16MhyrwaGoOfqjHuz5juQrd
	cD0WM0I7bCK12bJ2AUM=
X-Received: by 2002:a05:600c:1d0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bbeb8e0cb7mr24740755e9.24.1796374112322;
        Fri, 04 Dec 2026 00:48:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm36324285e9.7.2026.12.04.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:31 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:10 +0300
Subject: [PATCH v4 6/9] KVM: arm64: nv: Replace a pending SError when
 injecting a new one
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
Message-Id: <20261204-double_exception_v4-v4-6-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

The kvm_inject_serror_esr() function injects SErrors as the name
implies.  The bug is that it doesn't handle already pending errors
correctly in nested virtualization.

In vanilla KVM the kvm_inject_serror_esr() function always sets
the SError to pending.  However with nested KVM, it might set it
to pending or it might deliver the SError directly.  We can only
have one pending error at a time.  Imagine we enter the function
with an SError pending already.  In the current code if we decide
to pend the new error that's fine, everything works.  However if
we decide to deliver it directly then the pend flags should be
cleared but they are not.  So we deliver the SError directly and
then deliver the SError that was pending on the next exit or entry.

This bug can be triggered in the current code, however in a later patch
in this series "KVM: arm64: nv: Re-inject a stored SError after the exit
is handled" the bug will become much easier to trigger.

In the current code this can only happen when userspace changes where
the SError goes between two KVM_RUN calls.  For example, userspace
injects an SError with the KVM_SET_VCPU_EVENTS ioctl while the vcpu is
at vEL2 with SErrors masked, so KVM sets HCR_EL2.VSE.  Then userspace
uses KVM_SET_ONE_REG to move the vcpu to L2 and injects a second SError.
L1 takes SErrors from L2, so KVM delivers the second SError to L1
straight away, but HCR_EL2.VSE is still set.  When L1 unmasks SErrors,
it takes the first SError as well.

After the "KVM: arm64: nv: Re-inject a stored SError after the exit
is handled" commit then kvm_nested_sync_hwstate() only stores a pending
SError when the guest exits.  Then kvm_nested_flush_hwstate() re-injects
the SError before the next entry.  In between, KVM handles the exit and
may return to userspace.  If userspace injects an SError during that
time, for example on an MMIO exit, the stored SError is still pending,
without any change to the routing or masking.  So this patch has to come
first before the re-inject path.

Clear the pend flags unconditionally at the start of the function.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-229065@kernel.org/
Fixes: ce66109cec86 ("KVM: arm64: nv: Take "masked" aborts to EL2 when HCRX_EL2.TMEA is set")
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: Add how the bug is triggered to the commit message
v2: New patch
---
 arch/arm64/kvm/inject_fault.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
index aa2011cc0d5a..0f6a89b65074 100644
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -361,6 +361,10 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 {
 	lockdep_assert_held(&vcpu->mutex);
 
+	/* A new SError replaces any that is already pending. */
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
+	*vcpu_hcr(vcpu) &= ~HCR_EL2_VSE;
+
 	if (is_nested_ctxt(vcpu) && kvm_serror_target_is_el2(vcpu))
 		return kvm_inject_nested_serror(vcpu, esr);
 

-- 
2.53.0

