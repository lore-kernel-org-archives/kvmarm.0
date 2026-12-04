Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389886;
	b=dl4YyalKD496pOPFD633aU7DgpUfrvae/acqvbqH7mUywEeG33hNdEgWxZlEZGo6wTwX
	 iWQ2AmcfYkd7fgHnIvMq37m/2/BGaeJjQzglzxDeDZYMbW//pv6qcQdVTjoLaVVAF0+ga
	 P8HyFU48Bv0ZU9Pk5NM6n9j4QeWCAjqBWWNv5UYIWKc3xRjgsA/keipJzCpIyGL4AJTms
	 6UIUTD6wwGe3qe/m5y0MZRht9jLySUsGQYKQkoovJR/k6OJm/sjF3h8HHOh/bIvr2+3en
	 JUF/7mfM7xHlifpMiwhQZffcqiXMGhXcaEwumj191lmAweoGb82q/bXT1Mkeq5tscQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389886;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=XLpODxub8deDJvTLTGDHL7oo9k5AA3DkAo1rygjHESo=;
	b=jH67N8iMoJMQZK1aegY/hPuT3BVzP5rnONH5Zjs/Jn+B8eKfccp9KROzAF0UsBmS8JNN
	 vpJ1tEuYbUkTjSgJYawYv2k7etTHo/uyaM8PEwFeFaYp/m3bO+btHN8NLQehw47aRm9dx
	 fa+Do+WJO6+JIBNRDZbCAPLHN+jouqDfBw1UFpB5xwfNwwPkcVYFBM6uw6W1RN5Ex84vE
	 reCxrqdGF/ci1qC1lhlzkn7yL1JQ+5WhIqOybAMvbr7onyH3K9j6ZAkWnoShW5pt00UFH
	 foC9nwLNXFhxWmp38RaMC9wEq5hxdVTBArP6z0Q5iARi+1rUHKvZIZZlR4RbfsKyfEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wOlkLkvT;
	arc=none smtp.remote-ip=95.215.58.43
Received: from mta1.migadu.com (out-43.mta1.migadu.com [95.215.58.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B5D606A322
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 13:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B5D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wOlkLkvT
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=fGCcfr2MmNTQH1tJdOsnZpFbuvJwhokqWtvqGvVprBM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796389884; v=1; x=1796994684;
 b=wOlkLkvT51aTq+rR1qhCt3LDEaW9046YmR0zf1JrzeCgGb60SMWdPmz9i9oSEDBAxTpmkVXr
 Rl2AdmRfqzM4pYUCrkPfCxEEHZFUMmMrVof7WBqFuiteZ5uP7ena5wv1njveiUvXeF/WpBOHIcW
 4fxFn+wyeNJqOyYITI/9gTW8=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b717c4eee06c57aa;
	Fri, 04 Dec 2026 13:11:23 +0000
X-Mizu-Trace-ID: b717c4eee06c57aa
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso6397e87.1
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 05:11:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRKUvWy6SFcwTt/vucGc6vFaB4ikpYbKoZBOF2WzzvHoWn7E/KX9ql+HKGiesG1j06gO0BR1c=@lists.linux.dev
X-Gm-Message-State: APuU4Z+Yun3r9wD6uQffCYRtEK9ItiSVDkOHxvy/su30xo3XbXUG7dL+
	V5Yh/CsJQoCwIkk+2G/NKqo8NghqJotRU6n8kwwRo1TqvQ3EgcCfezD+/EgDsKkexnghpXyXsHU
	aAvNgdW84Tz9YQcXs43ft48KZJZ1ENISF9lmWSFuv
X-Received: by 2002:a05:6512:3ca7:b0:5c1:4bd2:df42 with SMTP id
 2adb3069b0e04-5c3853721e4mr81999e87.12.1796389880016; Fri, 04 Dec 2026
 05:11:20 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
In-Reply-To: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 4 Dec 2026 13:10:43 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzc_jW==ohAmGCt4kmrOf7dNc=SRhdD_KJankubgT-PEA@mail.gmail.com>
X-Gm-Features: Aa3M54oOlvjyX_6YimEqw110pXHtJsxhj58J0L4xE4wVuC-7MRa3LKOjiZw2Q20
Message-ID: <CA+EHjTzc_jW==ohAmGCt4kmrOf7dNc=SRhdD_KJankubgT-PEA@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: selftests: Pin vpmu_counter_access to one CPU
To: James Clark <james.clark@linaro.org>
Cc: Leo Yan <leo.yan@arm.com>, Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Colton Lewis <coltonlewis@google.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 15:36, James Clark <james.clark@linaro.org> wrote:
>
> The vpmu_counter_access test reads the maximum PMCR_EL0.N from one VM
> and then creates new VMs for each number of counters up to that limit.
> If the test migrates between CPU types the limit may not be valid for
> the new VM which causes:
>
>   ==== Test Assertion Failure ====
>     arm64/vpmu_counter_access.c:483: !ret
>     pid=9165 tid=9165 errno=22 - Invalid argument
>   ...
>     KVM_SET_DEVICE_ATTR failed, rc: -1 errno: 22 (Invalid argument)
>
> For example on a Radxa Orion O6 with 20 counters on the big cores and 6
> on the little cores, this happens on most runs.
>
> Fix it by pinning the test to the CPU that it starts on before any VMs
> are created.
>
> Signed-off-by: James Clark <james.clark@linaro.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
