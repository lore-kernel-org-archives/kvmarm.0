Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028520;
	b=ZOma/w/TSzmdnKvguY1NJIu8OAk+qHc8sEcdwFOLV3qaP2atwIKn9CNnytz3gwEsl0Nc
	 i2UyDgkDPDoJAVAREaW/ByKO/ZyssIHhx6jHi7fAcohS++Qsgf4IzHmd++36HVFQdDIZI
	 D1V9G93S1y2yjJAOLPnp1Nt3dVcD7XyBMf+NdCXNYWbeEqDqnAB+gn2I/mgtD1ayf8oi4
	 IfbcuSOwetQ0ZcMGv3T7AlApJLgiRobc0xRmGoqTj+trP2pKsDF1oHzHaHNuArp4dSFcl
	 /ob/EUwri4LM26pEFoFptS67klrXOObuQa0oRLxMRvZiYFDGPgpy78sRZ5COnRV+cng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
	b=Dm1LbkR+ccBZQ7jLtpZw9VzjlqBbJJA6q5UXzwQtrV6hSonGwf23ojg5GfG15dnffhse
	 x5bISRH7eOdhzs0ucRGRb5CXKRO4AcPkUHaq3+W+YAEjlCvMacJgfsePtRCl1NSjxDUhf
	 oV3mXn7Etc1h+6gv1XBkm0CSWZbsrNGo7xxvGGOPJXAZVjMu7z3Inl4ifKTQV2nt3PuEa
	 PUD8KtpB4VxgO9ZQq51fUPikBxE618IWIH+o0KmFQEchfgifzsRcE34GHrfauWurCRCGn
	 ZrajrvfDvBMosArP/meCmXEAdSpUk1HhSpFc1EtPn+klar5azJ43nsrfAGw437XIrbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="TYS/x93I";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F2F606A697
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F2F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=TYS/x93I
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so7143164f8f.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028518; x=1796633318; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=TYS/x93I0IhkOTY/Ae1ielxlv6Piqrw/ukmPc5n7oREcK/UA1ZiC74P3fx2xocn51B
         rzle7WMv44PqkYd6oJjdRor80QhQfvCvIyT/upCFOkJ4DEo7wa4kOX6WKWSOjZDAaGVJ
         UnN5a4VSF8Aiz7sn3rYgBj+JF2YZcCQYyHaGrEJ9bn9x69VBLiTpoGvX4ynKpZxRtQ16
         G8E9hdGvLF7QuJHMCF9nP1Tq3NY+TxUj7ecEpZIctUCacQAOtbyEH0OD/jwqiB0lF5al
         AfKp7SqdLJnI3720zg1NK6PXMCgQ8Emk4AlOVS9cl0lNbah47YcP+HXRvQzbmcztsRk/
         1qGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028518; x=1796633318;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=FTMqhe3ZFe/99SPdrMlA2sUMa/Czs4QPuOJTX5SDnyT6xhViARVxclVljnWbB5Q0Ym
         UN8VRppedWXcWvhg4mGo7edwmD49XIoHRiJiqRjsd9/dHDDJBw7sRbimugoKBQYRAA8v
         FkEySK8dtFqgA29UuxBkjrtawMa17chYKifGsz9Ni/h4ReFjk9QJ4hSxs7rYxRCkRhQe
         lgU6weLpavcm8re67QA/4RoHtdBnwMA0ErloTq0IB7IrDkNZgGzp/+rpJ0e0LFvJd6KB
         EKWHAjJhj+obEZ8awUtvp5W/Kb1dZ9nG1jEE+W/xxvglPOi8wGHW/WNwts+HKB/Lstvm
         6oYA==
X-Forwarded-Encrypted: i=1; AL+hErEwvD+WYQhKElwEzbA0UPmstU1fsfKuG3j/HIQqt16Si0MTbzeC6i8qN/uc8a70IJZv4kFg+8A=@lists.linux.dev
X-Gm-Message-State: APuU4Z945eGErUlxlKWTMUqRB/gXgFJJzW7eAI1x7mfiIKh8Y72Wzihq
	f671ZtbjsneYX9fbm0x2+YmpgLdUf1+Se+09Wdh/Z7aLorKkKL99oQalcbiylFRKysw=
X-Gm-Gg: AZFdTZdTt5tyGaZqpseNPm59yTpqgHOS68oZNjqGr7hfiOIEdBSqgaTOmudYifRJa+3
	/NTHVMXZ7C3gXPXaiGdXvzKSwkO2GO7RZohUJQJdIS/ywWNs8Vd+4H1iYqhnjDpZzvJIig8Wv7U
	r46oNIv4NGympMeCsQij/gR2s1irlk7rjmhbT/Si/4+dyykTb3u6Psk9l0CnXHPtGXCefK5vgCB
	l3vumgoCjjPRP5AjDKVY0gpkWAK2F5D2wDT/HvYGZOtoZGlITDORGS1qyDmynb8eFaTBohEstnx
	PyZhYZn+XKv3AU8p+EUC0Lpv8ByMqrdH36L9JLncVFLk8L0XHB3VPcjZ/fw70/4tRnQXilW62rD
	L+wGZ5og76//XRGy/p6X/rOZLzVDBaq9nvWpnU+XnazySBo9K+xXm4WWxAAkAGbbJ8GlNwvxz1K
	KK4ZZ6xqGcWWdoIH2hDVM+AJV1inuC0YtpVgmCPgPhzDdgvSidKZAqZVY+dA/el3K6lb804vqHw
	Izw78+q2jLTTXsKgUFQHhsrT+NUJi0dEcVtMmd9xd28SFup3J0+lpAqMu2EtytTeb/t4h9uWMl3
	ZHbEgFzJ0EZ2q6GZa3Tz
X-Received: by 2002:a05:6000:2881:b0:491:ef0a:1f5d with SMTP id ffacd0b85a97d-4be2d386aefmr20426362f8f.39.1796028518034;
        Mon, 30 Nov 2026 00:48:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm57666215f8f.23.2026.11.30.00.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:37 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:17 +0300
Subject: [PATCH v3 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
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
Message-Id: <20261130-double_exception_v3-v3-5-864856664b26@pereq.eu>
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

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0

