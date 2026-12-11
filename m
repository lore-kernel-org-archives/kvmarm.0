Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013371;
	b=tTYwZXqFULWKTjyKcLltDEElWK+Ru6FlUehmuaRtU4rQyyprLJxu90/FxiVR78XRKp12
	 03aMNFCQaPhUQ+sOyFMgoT3w+tFnkAt9OtZJSFSJ0Tx3aMgWrIbvJJOylf85C1y0ytmcN
	 WybtOmAabhGTSHVnP8DmWml5hxP4TH12FA+3ZApcG9/uRdy5guJszTVBW/M5Y94SNCNCS
	 2gEadDb6pJiHpVDi2TdTMMZ2aSgVKjjRwq7w7vEOpLtmBwqEg/S8JRGEmcf2uxOx2Y8Zt
	 3BvAjW4M263P/QNd3bZp5UhsE3wvcpnnj67/jKrfg5qL5q7rE2kE2YoERKSV3xJD/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
	b=Y0tDVk0TRkJgO5IhzDyLe9FlJYeYFztKs3nBFAtvOs8bfd7eCVTsicKz9XjNyyPH2/kz
	 3gZIhca+Bblz11eK+jBWXwlv0bLUvDK+WI53snBS/WhuWpm5khPI8ZFZesG4hV0hxK5hf
	 HK2WIEKliOUs8QQzq5cbpx/B691YWMrOWK759J8l+T13bGzyCES5DRi4YvTVwGgtGYYIx
	 BikUIywoDqcB7dEVcvEPyLpFbyseNclKI6FyJSCVr7qfiXYyt/vth/SaINSAu6E3QJ4Ao
	 oOKclaeTAGf3ibUE+kFKhuLKh4JmThNGXKiWdPrA151O7cdc82g87Gvzb5EhYUETaqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OccBSzeE;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E4960A6F55
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E4960A6F55
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OccBSzeE
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cbf700ddccso1089772b6e.0
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013370; x=1797618170; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=OccBSzeEkte82Cly3+4eu0/RALJoERaYbpnIr7hRXOtD0ujdKjs/YWKPppToLGFCZC
         h+kPbKpR1X7HYinUV0QAD0v4sd0Uu+u4uRCNmHcIPntlTiCM7uwt4ywWHAIAAmiYLI5g
         E7KjTNRUmIFPKGEOx6f09MUnTxHyyU74KynyKZt1GofeIZ5sBawtgzVl3AV7uGtjZrS0
         9OEnf4pawbvenROngD2S7HKxHUH1mn7MgpDRrXhf6/fsjHxqVtKGrmF3JV7259nFaNVq
         +SAHnYC90JMmN2dsyuw/uLyz4316+zRRAyk7AQ3m/22S0J9A3a0HJ/kmZuYwqgrfeHAG
         RoNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013370; x=1797618170;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=kYc6EaMSKMH2liH4LgHBZfs5C+C10oS80E0Bed6o4MhtvX50uiHzhZFJKZDlAiziCK
         MrdM3g870MQcjAv9MLK7P9H52hdu8sGSzU6hE80ZbnCoouYEY1tEqSKgaCVsaIXwjdHQ
         6zIcfI1t4vAAhMXb2nl5+Cw0mfujpFeE/NpYqqiORf11UAUJn0XVyyGo26hXL8VWzTgh
         i8fmOLgWeRk9VY18zLlJQGi2n4b+8UrwA5OwoQLtEPq9Etp7hX8rRoIZhklFbs/B81If
         H6lr2HqmAtVwT+ejRROnJWOZ+HuWVi/fo3+iJtQZCwMvRFqO0DqQTNpcZYJ8d0GFUnCW
         tZzw==
X-Forwarded-Encrypted: i=1; AL+hErG7sGybmz4jlhPD62rZA8EpXm53rBy86j29CQ00YXTfbPJ4oFVwpkMiwv8wpOYerciyqIkImnk=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Xh9q1DvWUFIEPUXuTfvrtbhMTqpTG/52yanLnzrRzxk2Z+kP2
	WO9zQsjPSRbfToJVS8qVJZvIL+yrJLx8vJHU8RlZgWMZEKM9va9+yThxneEW0vUavnHeie0rLwP
	JWodEH04kDigltZw6tUkWpFA4vQ==
X-Received: from ilbej8-n2.prod.google.com ([2002:a05:6e02:4e08:20b0:53e:21cf:3e01])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c16c:b0:564:48f3:dfa8 with SMTP id 5614622812f47-57fc6272cb3mr3994386b6e.11.1797013370003;
 Fri, 11 Dec 2026 10:22:50 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:17 +0000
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
Message-ID: <20261211182238.2460233-11-coltonlewis@google.com>
Subject: [PATCH v11 10/31] perf: arm_pmuv3: Expose number of general-purpose
 counters in sysfs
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

Expose the number of general-purpose event counters implemented by each
ARMv8 PMUv3 instance at
/sys/bus/event_source/devices/<pmu>/caps/num_counters.

This allows userspace (such as VMMs configuring
KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS for a Partitioned PMU on
heterogeneous systems) to query the maximum number of general-purpose
counters for a specific PMU without reading PMCR_EL0.N directly from
EL0.

Suggested-by: James Clark <james.clark@linaro.org>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 667ce27d2347c..1676f13cc7c38 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -457,12 +457,26 @@ static ssize_t branches_show(struct device *dev,
 
 static DEVICE_ATTR_RO(branches);
 
+static ssize_t num_counters_show(struct device *dev,
+				 struct device_attribute *attr, char *page)
+{
+	struct pmu *pmu = dev_get_drvdata(dev);
+	struct arm_pmu *cpu_pmu = container_of(pmu, struct arm_pmu, pmu);
+	int nr_cntrs = bitmap_weight(cpu_pmu->cntr_mask,
+				     ARMV8_PMU_MAX_GENERAL_COUNTERS);
+
+	return sysfs_emit(page, "%d\n", nr_cntrs);
+}
+
+static DEVICE_ATTR_RO(num_counters);
+
 static struct attribute *armv8_pmuv3_caps_attrs[] = {
 	&dev_attr_branches.attr,
 	&dev_attr_slots.attr,
 	&dev_attr_bus_slots.attr,
 	&dev_attr_bus_width.attr,
 	&dev_attr_threshold_max.attr,
+	&dev_attr_num_counters.attr,
 	NULL,
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

