/*
 * Copyright 2025, Sirius Contributors.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

#pragma once

#include <iostream>
#include <stdio.h>
#include <stdlib.h>
#include <sstream>
#include <fstream>
#include <string>
#include <vector>
#include <unordered_map>
#include <queue>
#include <assert.h>
#include <unistd.h>
#include <chrono>
#include <atomic>
#include <random>
#include <map>

// Global timing accumulator for GPU profiling
class GPUTimingAccumulator {
public:
    static GPUTimingAccumulator& GetInstance() {
        static GPUTimingAccumulator instance;
        return instance;
    }
    
    void reset() {
        transfer_time_ms = 0.0;
        kernel_time_ms = 0.0;
        compile_time_ms = 0.0;
    }
    
    void add_transfer_time(float ms) { transfer_time_ms += ms; }
    void add_kernel_time(float ms) { kernel_time_ms += ms; }
    void add_compile_time(float ms) { compile_time_ms += ms; }
    
    float get_transfer_time() const { return transfer_time_ms; }
    float get_kernel_time() const { return kernel_time_ms; }
    float get_compile_time() const { return compile_time_ms; }
    
    void write_timing_file(const std::string& filepath) {
        std::ofstream timing_file(filepath);
        if (timing_file.is_open()) {
            timing_file << "{\n";
            timing_file << "  \"compiler\": " << compile_time_ms << ",\n";
            timing_file << "  \"transfer\": " << transfer_time_ms << ",\n";
            timing_file << "  \"kernel\": " << kernel_time_ms << "\n";
            timing_file << "}\n";
            timing_file.close();
        }
    }

private:
    std::atomic<float> transfer_time_ms{0.0f};
    std::atomic<float> kernel_time_ms{0.0f};
    std::atomic<float> compile_time_ms{0.0f};
};