Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374111;
	b=rmbICFzV4spno3/cV0ThvnrcACXNgAfuISZj8fIm38zXfCXRQ7AB+Zj0kgMmfHShsWUQ
	 QG66ev4mv8UjKDs8Dbf0EHoAlEo7qFYlTLtJ9sOMmokcaADU6QMLmplprcVWwHt3zKyO/
	 ovnX5z3OLkOmBU0pXIRdJQywrA2q9yZZAIrHDM+n5MnfxedgJd/06++v/7mOHfVRskhfh
	 lUR3F0F3lCti50FG3iLEK2Y5GRFp7F+SvXrXaUHAg9n8np7VjTmFp+na+yTo8rVNz7DYr
	 I2sGFAQOAr7hBLy9uONKDLRK2BeF1ijWGj/YjWGUFPoSi6B66RlzSQK6S8UXGRr5CxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
	b=CkAUMZ7orxo/2dL/r5C3qtv2R5cpyZ9aPVyDZvFonCAW5zJA8tA3BABkM8PR9CWrSKUm
	 HATmLp2ps6cASiCHWBcyKgI+geDYlIGRIcVfoQ8U7nLQrXbeAsxgIphN7XfjaJ+zLpb7I
	 ONMGTq8+0SIqZ3qouqBKkV+CoRR5KQ/QsZouKZnhagsbSM3GFUlj0veb1/+/+yM1tzny5
	 sfEmgkzD1M9xl+eHBLPxA9uamPqvsWSm2yYYtnx8VRZ8nXqB/ybQQ2cSnm13hJT2/aM82
	 2qxsBOrZ2QMdtl6Ud9R1R0vH/8REh+9baKoqRPEMYQwTjtyIiKMVND3ZFoD7W8zTh+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P3YvMFVq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50AC606A6A5
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 08:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50AC606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P3YvMFVq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so5957235e9.1
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374109; x=1796978909; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=P3YvMFVqjvrYySXa3n6MJDAM/OoNhvPWrXiXhWxbW2TqPGhEfHJRptxaAlkAq9PKXW
         FKssVU+RsME75z+brS2sjYGqXpzbOBmQYFiXKw//+ju69jZrYcTwpBA9sP7tkF4kgPS0
         iFEI7ZCpHMNtVEmS7rq22kPZXaLGEL9w9ixbZbb454chKFnxGb+VNEq4sZKsAT4ZfPC5
         f8PhV2wqKk1tvs0Q582p/Wh43Pfc/SIAGIU+o4P0OskysHvvFtpwEpQDqJiOefwA25Zp
         /v4reyY6LpFHv608wHPZwqxeE+5omNnLJsR1FVnccJYZf3kN17jD4bOASPM0eSggmTGv
         gowg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374109; x=1796978909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=VGNvUefoUwY7cO+Hx8hub9eBNZnfRJ3kWtmdCqePkOIlgE45bG22GmXUfvx9hDDQ3s
         nYLnDabaQBy4udCyJfJ1GSu5wbNALDp7WTzVa2P7jCknqK2dTRTHMrzZwKJM0GlNToXH
         wsp278X4NTc9EJfxz1OFARRcMvsQW/Mqjyh4YvuSsR/cjy60UM+PcGrVaouQGwHnD2W5
         pSD2CK2iXQRa7+70jetiILWPYggDZUuBqFZgpsnOF6G42ef/RZ3kqLCZJ5HccSyecybl
         WOiVhbUSkKzYINb9vS4qtmN284jxeNfOW+4WIZ41OP7XJoAWuPBjAR/3M/TqyQkme1LI
         UWDA==
X-Forwarded-Encrypted: i=1; AL+hErGBXTnDw3J+l30+XDj6erjb0CtOmirHMH+4uqs+BU/gc+dxAan5cQ1qS007uERXjpvFq6Cv7C0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+o0J+AL61FGr8a6qVYAylCaw97oM2QiU/ZxlCbPIf8GHiLHgLz
	49Vh2n5DOjDkWg20niNge97OzQH3EOvw3M6Nihi8dcV8zdPm1iXT56CnmOl0zSgG7/Y=
X-Gm-Gg: AZFdTZeG46gQaf1ZCTm+Zj62Rr1n8RBLue8sCzz/OExeJ5xusgg31D+6rqSMgGrkN2A
	o2OpgY17h/uC2zoE5Ow014epKwfkGPKEC4dpGMlEYR754xtyXBWqsGvpv8dh4BmdJ6zkjj0tKje
	9Qc4DcJ/w95ofoJYXzEAGl9+2XwwWS9RSmFhF707udjWGKlVcweRZfLsDiOIEa2RGoLQmMAJA3G
	+TiHzB0mh86goBmwtMY3XjKAt4CjzBXQuDlPHAvsmSgGhfQM3lUKKTVn35Qz65DLoXMD/9OBtIC
	hXhR0amS7GQFVGazV9wwwnQlgB5erd6QjGNnoqM3OWBR/psqLvL8tF4P5VBqvYEw4TgcQP3frBH
	A5HxMuXd0FKt8GtjtNybD64ETiqlWkdmyXhME2d3srq2Y7xgRMHwFDrnvIAPofFyu5izC5f7EZ+
	wwbmOG6+1r0mc2dgmsVltvaPe52HMMzogueVpvTSaOGzDRCRbyVvBQHBsAEj2x6wpiTkaVZl84Q
	ARSI4srlKxD7I5lEYqM8FDAT7DZsrLzTGU/KzmE2KY0go+m/OFVH/BcANYePCzkTlhsa0OEuskO
	SYqJ4kEeU2JiWT0i/BwdZ8iRhs1YhGIy8vpCviw0
X-Received: by 2002:a05:600c:6291:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bbeb8bb713mr22940815e9.19.1796374109328;
        Fri, 04 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm143303625e9.8.2026.12.04.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:28 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:09 +0300
Subject: [PATCH v4 5/9] KVM: arm64: nv: Discard nested SError in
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
Message-Id: <20261204-double_exception_v4-v4-5-523921511673@pereq.eu>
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
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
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

