Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013399;
	b=x2xpjnhOl20dmCOytVWieqzz4UEsF5Sl3oNWBk4HEt4zTN5hIOJ0NpzwlpV3zYzl9Hcm
	 ukPkxPpIAco3Bt4W7+J3auGhbwUctO7FSkC5QxASPyGLk/fqrBEEpIzezQS8tx4QcKXhX
	 mW56mwKAMUdBQ2x5bNH+7ilL26hIi0BKsC38r2Vs1ryNbHNJHhBfvIsNRg76nmbeHj/Qs
	 yJfig2iiqvsYsFTGkVz4WpWwpWFtrw3BQT2cKjkiK/GaiAoxlfM/66f1Cg/+J4eTjxNAF
	 Q5eibhp5rP2XuUG7eLYkjw1S+GPpuwweaqKi32TcUeCbsAbfwqzd/iUZaApXkEVmhLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P79hUDevOpi96/jEfoCHL2LbugOb0rHgdyYtZZf2C3A=;
	b=uxnyKTM4ms8fZEbPsgV+FowLmJktem+krZtT4TMBHwUUoEE48+gIBvp9Ajghy0B5MyKL
	 I8WtMjbos9fvq5lBmgl+W9iKQZeBROUW96ily8LIMmvLgjcg6Otkp3ZXueIyiptNqbTN9
	 ArCRM2ElefU3+en30BS277D+kV85DXeqP8NIn5RJz7XKqwypNfmqKkeJwndyhzHCVviOa
	 q14GyOEezifYZykzDHaa3CP2yLk87jb7kCyUVF9ftNfXvaD7RQ77B+f7KwX/WcNJe0Vkw
	 NGZzOQBK1RiiGqNhyBW2T67TBemCJ7EIX1XdXFiesxOV4r0TVOCT7av1o76xRNGic9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9QU3FsV;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F4A60A5BDC
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F4A60A5BDC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9QU3FsV
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cbf700ddccso1090298b6e.0
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013398; x=1797618198; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P79hUDevOpi96/jEfoCHL2LbugOb0rHgdyYtZZf2C3A=;
        b=f9QU3FsVeO2Vb9V1KoKWdM389X26mAahpYhHjKkqyRXeTLK0E6lmjEnDHxYTbnTtmM
         d25hNyhsGrS8ran8CejmysJ66PEXBeWFNeqHxghoZ73CEEEsQYW63RWY4odDmiqW6i5a
         tyo6dyXqxMk/AAVj0iwIbUWpZtwNWij64aVSrPbr4mDeLAlh32YcL1Wb2Vk7YdxhC5d9
         pvPPCWbRSFMTB9Q3PErs4w8DX8RzhvpIvHpx4Krr+QDARlTzoEnb2Vd7CZXC93pzmmgG
         lpoipbHBxBAiSq9oOI6GYTFzttHtLnKLB7cv6/tLM+Y3QBJfrzvq3zP9BN1jGfT4c2Yb
         wqGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013398; x=1797618198;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P79hUDevOpi96/jEfoCHL2LbugOb0rHgdyYtZZf2C3A=;
        b=WYAUURCC00T6khSyAwk6v8qTmWhiviMI7KGfdnhD1oVkIXHTw6jCKVu5d7QJspFfEJ
         ZY3xYUpkAPJrjLKB5HgH4ZNADSa0bIoMOhkRRm5Go2XFQR43kHEXJcomUR3UjTrlMRUh
         h+ERncNx1F9IlR/PJvvISRRwZPnkkudNuvc4lADdb8P7a9ZUpVCzkKJpTf/7qj2DFkF6
         ntE7c+V+04X4n9ntFAn/GEXDq+stGQiW+gzSaRzLmGdRhI6juBbcjedEFNmymkheLn5R
         EYVqReGuOwqhVcR2CBK/g/Ycl2Cwdc2Ae76N5VCPt4m+YKOkT+ryiPFpLoC8NxyvlgKX
         Ke3A==
X-Forwarded-Encrypted: i=1; AL+hErGa4incrHJXPoyjuWx6UV8HV44/vIACbODqZFlGrATVUiq6EY7nbcWegIxdjemCrOC1LYFlITw=@lists.linux.dev
X-Gm-Message-State: APuU4Z8MFFWsNFkXR36U/gN4HBbAaHgr0qiQxhsK4HAW7QD6u/g0D3t0
	YUqSHEgemkA+XPm7EMsCnLpTL7oN4r1ZKX7KVoBQAclKG18MZaUHiKjkRSQzIBdPDgJlHKJmYko
	khzGbfgCpBhZCKbYEX90KW1SJCQ==
X-Received: from ilbek18-n1.prod.google.com ([2002:a05:6e02:4f12:10b0:54e:8b50:f9d4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a29:b0:57f:8573:1db4 with SMTP id 5614622812f47-57fc6272cbemr3720879b6e.21.1797013398052;
 Fri, 11 Dec 2026 10:23:18 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:34 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-28-coltonlewis@google.com>
Subject: [PATCH v11 27/31] KVM: arm64: Forward FGT traps for PMXEVTYPER_EL0
 and PMXEVCNTR_EL0
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

When an L1 hypervisor runs a nested L2 guest with a Partitioned PMU
(vMDCR_EL2.TPM == 0), L1 relies on fine-grained traps in HDFGRTR_EL2 and
HDFGWTR_EL2 (PMEVTYPERn_EL0, PMCCFILTR_EL0, and PMEVCNTRn_EL0) rather
than coarse-grained MDCR_EL2.TPM traps.

Add SYS_PMXEVTYPER_EL0 and SYS_PMXEVCNTR_EL0 to encoding_to_fgt[] in
arch/arm64/kvm/emulate-nested.c so L0 forwards fine-grained traps on
selector-indexed PMU accesses to L1, using PMSELR_SEL to check
HDFG{R,W}TR_EL2.PMCCFILTR_EL0 when PMSELR_EL0.SEL == 31 and
HDFG{R,W}TR_EL2.PMEVTYPERn_EL0 otherwise.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/emulate-nested.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index 5fa2570db639b..bd353aa2d0f18 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -1324,6 +1324,7 @@ static DEFINE_XARRAY(sr_forward_xa);
 enum fg_filter_id {
 	__NO_FGF__,
 	HCRX_FGTnXS,
+	PMSELR_SEL,
 
 	/* Must be last */
 	__NR_FG_FILTER_IDS__
@@ -1875,6 +1876,8 @@ static const struct encoding_to_trap_config encoding_to_fgt[] __initconst = {
 	SR_FGT(SYS_PMCNTENSET_EL0, 	HDFGRTR, PMCNTEN, 1),
 	SR_FGT(SYS_PMCCNTR_EL0, 	HDFGRTR, PMCCNTR_EL0, 1),
 	SR_FGT(SYS_PMCCFILTR_EL0, 	HDFGRTR, PMCCFILTR_EL0, 1),
+	SR_FGF(SYS_PMXEVTYPER_EL0,	HDFGRTR, PMEVTYPERn_EL0, 1, PMSELR_SEL),
+	SR_FGT(SYS_PMXEVCNTR_EL0,	HDFGRTR, PMEVCNTRn_EL0, 1),
 	SR_FGT_RANGE(SYS_PMEVTYPERn_EL0(0),
 		     SYS_PMEVTYPERn_EL0(30),
 		     HDFGRTR, PMEVTYPERn_EL0, 1),
@@ -2617,6 +2620,16 @@ bool triage_sysreg_trap(struct kvm_vcpu *vcpu, int *sr_index)
 
 	case HDFGRTR_GROUP:
 		fgtreg = is_read ? HDFGRTR_EL2 : HDFGWTR_EL2;
+		switch (tc.fgf) {
+		case __NO_FGF__:
+			break;
+
+		case PMSELR_SEL:
+			if (SYS_FIELD_GET(PMSELR_EL0, SEL,
+					  kvm_pmu_get_pmselr(vcpu)) == 31)
+				tc.bit = HDFGRTR_EL2_PMCCFILTR_EL0_SHIFT;
+			break;
+		}
 		break;
 
 	case HAFGRTR_GROUP:
-- 
2.56.1.987.g2ec0ab4260-goog

