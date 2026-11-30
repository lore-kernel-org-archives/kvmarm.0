Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028523;
	b=qrdePC2DdulIj0RT1P20pxf7OoQkMVJDYH9ifSa7Bnjg2cQ58urXgLy5HWTJLI/TF+dc
	 UCNf+yAbUuRGHrdkrylaBpkXEu8zEgZwkD1GQkpXHqJ55rjMbtRKxihBWX9VvSLs+B/WP
	 SHmuLfQRotCR91YKb5HSj9+61zDX+7Z6smfHDau9kYfK6jinpf7r+pkl+IWqqxO4Lh+eR
	 4LzMhvje/DduZFKlnTVQDQKvYcPmp2wOtPsn0E04b5auTYROV2S6IS/21vWYDsRfsf/Yc
	 ZG0YhQnoxIvJJCNeiWA8wJGvqRxAwi4mKvxa7spgTzSt4EErsDrVar9YPD1U/9SQDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9Uu7SJVciUVRBD54igsENm5KVha62oQwpgXU1M0a59Q=;
	b=ltZ3P4BTskiu3x+y1Pt8WUXXxuQt1d2Qv89XVHMudzUI1MdvRqxkg7jB0n0VV77MKNNr
	 D4PJHRiWPpckHtBTstJp6wSd4hcVmo2JcKktDUNuOPkqNRsyEOInGDb5dSUPGDCpeZ0CI
	 Ps8a9ZyrcjD0VWmeNSuN4qddnZlofb12QRulQirvh8wGCUSLi9s65aOz9qtBiPTVqvbo+
	 bcebl2GMm+sG91hiee7M4ZykwYMx7b5GN7zre3kZCRkbH/A8E8Rm+hXCoGJp2C6QnxZmW
	 LO792whGjt0n8ihnfRF2W1eyTl4LZlI4yhMs1Z19vFQdMkHOd/KfZ1rAr4aD9uZQ22w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RdJ+cHyC;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5E5606A6AE
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E5E5606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=RdJ+cHyC
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so104616955e9.2
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028521; x=1796633321; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Uu7SJVciUVRBD54igsENm5KVha62oQwpgXU1M0a59Q=;
        b=RdJ+cHyCC4dWiaPf0mlcvBuyzwCk34GFYbWA/5pjpSwjNmFqAxyERgfT34djU5CCYW
         jxnltURrdbN1LGHu6vgxXiMDtJ5b+K4Fq1mOueewGRDexAaukvOxl6A82kUYXHVXk7eq
         cKv+jfijYWDZg+/eh7bHDX5z+Rr8Lk9KTkmO8IWyFh1dvSrysY7GdO1G9u7XgRLTHGKD
         brWBjoIdI3XLblmKpo/pDTabHtoxqVwb1Y3sVXocfoPdxJntWQiPhePYPhXD7Zil5gFs
         eU2+H8VU5nomCKynHpdg1pkPNZvHN0eX4b2ptymCV1lgSKeQ8gn/Ohtph68uF8BlN0vd
         B9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028521; x=1796633321;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Uu7SJVciUVRBD54igsENm5KVha62oQwpgXU1M0a59Q=;
        b=Nb3EUZz7c4cNiGXZQch6yL32MasVEIT3Mu5FVyfo7Rii0f1nba/uL6tXf/jGzPxmsp
         44t5bTmvMGffdwvFrb9XyWtl7wSJ7By6Wsw0fGhwkb4ZHzbn0CCkhSlNDxNvhGakzajf
         iD8jh6oHvabMyJKAX+PM+5UbeW9+2kWNSCc3mA680bLt7FJBkKialZWo9oaiFHXph4kY
         5/vOESycUoAkVafML9Xl+yrsrRmC6TId0Ktj6teCqqmv3/xleSMhyZT6qvgGTOxZAZXS
         LMMyuNqDX+6q1uHsUJgB5qL8KSwM9FhIeJkCxYY5YwtDx5t+ivi5P7VNqIL+K4ZTAvec
         EM8Q==
X-Forwarded-Encrypted: i=1; AL+hErG3RDVTWDnFBFO45PgLl+iMLu8cWQKVk4mulWH7yixm/7Jgy0BdABx0ggDZa01hOtaEUoqjxdI=@lists.linux.dev
X-Gm-Message-State: APuU4Z9HOg0qH+jD7zVVpMdQs5VN0NRhXApxAhYln43rcggnVHPlj6RG
	T/5uzM7AOgqHT0pwg0In8fcEwFHBE/9jx2qdlQo+E9VqLsNuXeTB2LplV6l6cd8rw4o=
X-Gm-Gg: AZFdTZcQuNDhHoNIVYG14BLGXIEs0x3cuIxDHHFKfInuPW8/Vl4NZrXwO7IWFqZX1vo
	rh1ZdHfmqjJb0tfsbPwNdYB3fSB46+REoo31y/eFz4w/uNwKdDGveQhRbYvDz/ZuUct/AG8fML3
	kbMVlkOnmJJqip5mIc0A/9DkR1S1QUa+pc7xtHfs16Xb0dYh0O0k0brRo/ORLcP7+7+9hy8ySeF
	fjX+tGNtp0idQoEPUW/orgwMj8G71eylQWplXR+YsPcTM9Xtly8ZE9NHVhrOcrM+/M40xOiT/V5
	5x7rclRAcdZ8lXPTu7gXUs9XdftruEnwV7ZNZI149qZVn3jWnk+NICqeWrkAKJOlO5EjXfvuEFb
	DNojQmjZ/uzJRE1zIAZ/pPPrtOD1rj9Ygxi5vIvzfbUazqcghkGLkQ6zaI2jLzDNnn0lbkMfpxG
	SUr8fMJM9N77CHMTbWRcemRpEo1AOZ3nBM8vDNKO7K8+ItZJtR5y3l6lb76MnDeCpfa7r7vQncz
	Ky6KWWRCG0+yo1vzrGfczHiFtiKzNG8Nh4odGhLyHspk6H0FjdIRtVNRjT1Y58R793lBn62PgGh
	MoDUmn+W4EF+WtDBIb5b2enYpKURJLBDNndgQ0K/
X-Received: by 2002:a05:600c:e558:10b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bbc9f80cb1mr3657735e9.1.1796028520907;
        Mon, 30 Nov 2026 00:48:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1019819865e9.3.2026.11.30.00.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:40 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:18 +0300
Subject: [PATCH v3 6/9] KVM: arm64: nv: Replace a pending SError when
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
Message-Id: <20261130-double_exception_v3-v3-6-864856664b26@pereq.eu>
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
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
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

